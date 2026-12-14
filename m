Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088AC606A32E
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m5PMtBIm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BwOVA1IR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QXxG31pN;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERV0+Lwi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dhNUZHs1Pbe3J+XET0wocGkUqbtwlzAft+ymcM3MLS8=; b=m5PMtBIme953qaetmU8aDJyvvA
	By2fF/+OrLBJWdT13/EfOzjdBpLhDZAutTuk9gkhQAxJAvdPHgN1Sa2yMQ3JC1S6G+p3UZvBAjV7i
	1rm2ClKyZobhT9qXctEHO5ROOgc5osmAuOn+DxFG/TVHkSdZcOpLTJ+1QFnPxK3txtpo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcvn3-000000007ac-0S42;
	Mon, 14 Dec 2026 02:27:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xcvn2-000000007aN-27m6
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BalwxxIcLrhU1WQ10tp+3e1M4L7wXJnj8MSI+bKtKcs=; b=BwOVA1IREEPVdV7VVNXkso34V6
 ri3ZTkOMhuVM1BjX6M7LAubUGXejVc443kuN/bTD/TWC9xQsfjD7Cx4O4HbsDuXk891kRn4K1MiTd
 fng2zVwEbthN07ULN2EI6p0TOfxJOma5ZvJdg79xXnhbtTHUhrqaX9p9ULQp4VnGwkVE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BalwxxIcLrhU1WQ10tp+3e1M4L7wXJnj8MSI+bKtKcs=; b=QXxG31pNcAZlVrBFCcXcMLbQmn
 nvMzL6/PEaeFAVhaC7Xz0BeZn/fCrzkb/QBpvNo1FGwGWPOmsZIdYK0lkzig/UUQmDJaLzS6EhgpJ
 6am7FVYN1KfeT2TAHXTO86iBJ/d1xHC+ukX1mQtpWABPGTFYk40qk9COQGylh3U+vnpk=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcvn1-000000007Ac-15MR
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 02:27:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F1E2B44773;
 Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75A81F01567;
 Mon, 14 Dec 2026 02:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797215261;
 bh=BalwxxIcLrhU1WQ10tp+3e1M4L7wXJnj8MSI+bKtKcs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ERV0+LwiNUeHp3H7OqsgziPgbsYxF77kwsxTMVwgw+fSv7Sn99uiJrtO8UCmEOr36
 vJ+nw7FUqTmjIXokV0/YllBwJY96srIi+Ay9Qo0zUCaoEUe7wcmunZW/fhJ2mdK5uH
 LGN6Os6kjWANQkLCmKzm+7xK/dtwXVYgK+zG396dGt0tSiM9YJ005TCT/s/DdepDmx
 +XG2TtbcJ3R1caZQMwD6lg40ay3f9TY6GYdQxTvmj2ohIULU/9blHgNc85c1C2CoXl
 CZ2nqP/7ht/vOK1QdKHrCjHzyVilraq8jstPlUHTd/vaAFbLbBzCike0vLrJAXVrnD
 d7uPbzYCT9iHQ==
To: linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Date: Sun, 13 Dec 2026 18:26:08 -0800
Message-ID: <20261214022608.72385-6-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
In-Reply-To: <20261214022608.72385-1-ebiggers@kernel.org>
References: <20261214022608.72385-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcvn1-000000007Ac-15MR
Subject: [f2fs-dev] [PATCH 5/5] blk-crypto: Add KUnit tests for keyslot
 management
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org,
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KUnit test suite for blk-crypto-profile's keyslot management using
a mock blk_crypto_profile, covering:

- Basic get/put, active fast-path reuse, and idle slow-path reuse via
  blk_crypto_get_keyslot() and blk_crypto_try_get_keyslot().

- LRU slot recycling and hash table unlinking on reprogramming.

- Single-slot and zero-slot profile edge cases.

- Error recovery when keyslot_program() fails.

- Key eviction via __blk_crypto_evict_key().

- Hardware reset recovery via blk_crypto_reprogram_all_keys().

- Wait queue wakeup when all slots are busy.

- Concurrent lockless RCU lookups, reprogramming, and eviction.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 block/.kunitconfig               |   3 +
 block/Kconfig                    |  12 +
 block/Makefile                   |   1 +
 block/blk-crypto-profile_kunit.c | 611 +++++++++++++++++++++++++++++++
 4 files changed, 627 insertions(+)
 create mode 100644 block/.kunitconfig
 create mode 100644 block/blk-crypto-profile_kunit.c

diff --git a/block/.kunitconfig b/block/.kunitconfig
new file mode 100644
index 0000000000000..9c5c0e5f58e2c
--- /dev/null
+++ b/block/.kunitconfig
@@ -0,0 +1,3 @@
+CONFIG_KUNIT=y
+CONFIG_BLK_INLINE_ENCRYPTION=y
+CONFIG_BLK_INLINE_ENCRYPTION_KUNIT_TEST=y
diff --git a/block/Kconfig b/block/Kconfig
index 70e4a66d941ff..5bae70e929123 100644
--- a/block/Kconfig
+++ b/block/Kconfig
@@ -209,6 +209,18 @@ config BLK_INLINE_ENCRYPTION_FALLBACK
 	  by falling back to the kernel crypto API when inline
 	  encryption hardware is not present.
 
+# Built-in only because the test calls internal non-exported blk-crypto symbols.
+config BLK_INLINE_ENCRYPTION_KUNIT_TEST
+	bool "KUnit tests for blk-crypto" if !KUNIT_ALL_TESTS
+	depends on BLK_INLINE_ENCRYPTION && KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit tests for blk-crypto keyslot management,
+	  including LRU slot reuse, error recovery, key eviction,
+	  reprogramming, and concurrent RCU lookups.
+
+	  If unsure, say N.
+
 source "block/partitions/Kconfig"
 
 config BLK_PM
diff --git a/block/Makefile b/block/Makefile
index e7bd320e3d697..daea857c9d065 100644
--- a/block/Makefile
+++ b/block/Makefile
@@ -38,4 +38,5 @@ obj-$(CONFIG_BLK_PM)		+= blk-pm.o
 obj-$(CONFIG_BLK_INLINE_ENCRYPTION)	+= blk-crypto.o blk-crypto-profile.o \
 					   blk-crypto-sysfs.o
 obj-$(CONFIG_BLK_INLINE_ENCRYPTION_FALLBACK)	+= blk-crypto-fallback.o
+obj-$(CONFIG_BLK_INLINE_ENCRYPTION_KUNIT_TEST)	+= blk-crypto-profile_kunit.o
 obj-$(CONFIG_BLOCK_HOLDER_DEPRECATED)	+= holder.o
diff --git a/block/blk-crypto-profile_kunit.c b/block/blk-crypto-profile_kunit.c
new file mode 100644
index 0000000000000..51e57d37a72f8
--- /dev/null
+++ b/block/blk-crypto-profile_kunit.c
@@ -0,0 +1,611 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for blk-crypto-profile keyslot management.
+ *
+ * Copyright 2026 Google LLC
+ */
+
+#include <kunit/test.h>
+#include <linux/atomic.h>
+#include <linux/blk-crypto-profile.h>
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/jiffies.h>
+#include <linux/kthread.h>
+#include <linux/lockdep.h>
+#include <linux/prandom.h>
+#include <linux/sched.h>
+
+#include "blk-crypto-internal.h"
+
+#define TEST_MAX_SLOTS 8
+
+struct test_crypto_profile {
+	struct blk_crypto_profile profile;
+	const struct blk_crypto_key *hw_slots[TEST_MAX_SLOTS];
+	unsigned int program_calls;
+	unsigned int evict_calls;
+	int program_err;
+	int evict_err;
+	unsigned int last_evict_slot;
+};
+
+static struct test_crypto_profile *
+to_test_profile(struct blk_crypto_profile *profile)
+{
+	return container_of(profile, struct test_crypto_profile, profile);
+}
+
+static int test_keyslot_program(struct blk_crypto_profile *profile,
+				const struct blk_crypto_key *key,
+				unsigned int slot)
+{
+	struct test_crypto_profile *tp = to_test_profile(profile);
+
+	lockdep_assert_held(&profile->lock);
+	tp->program_calls++;
+	if (tp->program_err)
+		return tp->program_err;
+	if (WARN_ON_ONCE(slot >= profile->num_slots || slot >= TEST_MAX_SLOTS))
+		return -EINVAL;
+	WRITE_ONCE(tp->hw_slots[slot], key);
+	return 0;
+}
+
+static int test_keyslot_evict(struct blk_crypto_profile *profile,
+			      const struct blk_crypto_key *key,
+			      unsigned int slot)
+{
+	struct test_crypto_profile *tp = to_test_profile(profile);
+
+	lockdep_assert_held(&profile->lock);
+	tp->evict_calls++;
+	tp->last_evict_slot = slot;
+	if (tp->evict_err)
+		return tp->evict_err;
+	if (profile->num_slots == 0)
+		return 0;
+	if (WARN_ON_ONCE(slot >= profile->num_slots || slot >= TEST_MAX_SLOTS))
+		return -EINVAL;
+	if (WARN_ON_ONCE(READ_ONCE(tp->hw_slots[slot]) != key))
+		return -EINVAL;
+	WRITE_ONCE(tp->hw_slots[slot], NULL);
+	return 0;
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(blk_crypto_profile_destroy_action,
+			    blk_crypto_profile_destroy,
+			    struct blk_crypto_profile *);
+
+static struct test_crypto_profile *test_profile_create(struct kunit *test,
+						       unsigned int num_slots)
+{
+	struct test_crypto_profile *tp;
+	int err;
+
+	KUNIT_ASSERT_LE(test, num_slots, TEST_MAX_SLOTS);
+	tp = kunit_kzalloc(test, sizeof(*tp), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, tp);
+
+	err = blk_crypto_profile_init(&tp->profile, num_slots);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	err = kunit_add_action_or_reset(test, blk_crypto_profile_destroy_action,
+					&tp->profile);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	tp->profile.ll_ops.keyslot_program = test_keyslot_program;
+	tp->profile.ll_ops.keyslot_evict = test_keyslot_evict;
+	return tp;
+}
+
+static struct blk_crypto_key *test_alloc_keys(struct kunit *test,
+					      unsigned int num_keys)
+{
+	struct blk_crypto_key *keys;
+
+	keys = kunit_kcalloc(test, num_keys, sizeof(*keys), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, keys);
+	return keys;
+}
+
+/* Test initial programming, active fast-path, and idle slow-path reuse. */
+static void test_basic_get_put_and_reuse(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 4);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 2);
+	struct blk_crypto_keyslot *slot1, *slot2;
+	unsigned int idx;
+
+	/* Key is not programmed yet. */
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
+
+	/* First get programs a slot. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot1),
+			BLK_STS_OK);
+	KUNIT_ASSERT_NOT_NULL(test, slot1);
+	idx = blk_crypto_keyslot_index(slot1);
+	KUNIT_EXPECT_LT(test, idx, 4U);
+	KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[idx], &keys[0]);
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
+
+	/* Second get and try_get hit the active fast path without reprogram. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot2),
+			BLK_STS_OK);
+	KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
+	blk_crypto_put_keyslot(slot2);
+
+	slot2 = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
+	KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
+	blk_crypto_put_keyslot(slot2);
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
+
+	/* Drop last ref so slot becomes idle, then reacquire via slow path. */
+	blk_crypto_put_keyslot(slot1);
+	slot2 = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
+	KUNIT_ASSERT_PTR_EQ(test, slot2, slot1);
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 1U);
+
+	/* Unprogrammed second key still misses try_get. */
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[1]));
+
+	blk_crypto_put_keyslot(slot2);
+}
+
+/* Test that recycling an idle slot picks the least recently used one. */
+static void test_lru_reprogramming(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 4);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 5);
+	struct blk_crypto_keyslot *slots[4], *slot;
+	unsigned int i;
+
+	/* Fill all 4 slots and release them in order 0, 1, 2, 3. */
+	for (i = 0; i < 4; i++) {
+		KUNIT_ASSERT_EQ(test,
+				blk_crypto_get_keyslot(&tp->profile, &keys[i],
+						       &slots[i]),
+				BLK_STS_OK);
+		blk_crypto_put_keyslot(slots[i]);
+	}
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 4U);
+
+	/* Touch key 0 so key 1 becomes the least recently used. */
+	slot = blk_crypto_try_get_keyslot(&tp->profile, &keys[0]);
+	KUNIT_ASSERT_PTR_EQ(test, slot, slots[0]);
+	blk_crypto_put_keyslot(slot);
+
+	/* Programming key 4 must recycle key 1's slot. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[4], &slot),
+			BLK_STS_OK);
+	KUNIT_EXPECT_PTR_EQ(test, slot, slots[1]);
+	KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[blk_crypto_keyslot_index(slot)],
+			    &keys[4]);
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[1]));
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 5U);
+
+	blk_crypto_put_keyslot(slot);
+}
+
+/* Test a profile with a single keyslot. */
+static void test_single_slot_profile(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 1);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 2);
+	struct blk_crypto_keyslot *slot1, *slot2;
+
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot1),
+			BLK_STS_OK);
+	KUNIT_EXPECT_EQ(test, blk_crypto_keyslot_index(slot1), 0U);
+	blk_crypto_put_keyslot(slot1);
+
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot2),
+			BLK_STS_OK);
+	KUNIT_EXPECT_PTR_EQ(test, slot2, slot1);
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
+	blk_crypto_put_keyslot(slot2);
+}
+
+/* Test a profile with zero keyslots (passthrough to underlying devices). */
+static void test_zero_slot_profile(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 0);
+	struct blk_crypto_key *key = test_alloc_keys(test, 1);
+	struct blk_crypto_keyslot *slot = (void *)0x1;
+
+	KUNIT_EXPECT_EQ(test, blk_crypto_get_keyslot(&tp->profile, key, &slot),
+			BLK_STS_OK);
+	KUNIT_EXPECT_NULL(test, slot);
+	KUNIT_EXPECT_NULL(test, blk_crypto_try_get_keyslot(&tp->profile, key));
+
+	KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, key), 0);
+	KUNIT_EXPECT_EQ(test, tp->evict_calls, 1U);
+	KUNIT_EXPECT_EQ(test, tp->last_evict_slot, -1U);
+
+	blk_crypto_reprogram_all_keys(&tp->profile);
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 0U);
+
+	tp->profile.ll_ops.keyslot_evict = NULL;
+	KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, key), 0);
+	KUNIT_EXPECT_EQ(test, tp->evict_calls, 1U);
+}
+
+/* Test that a keyslot_program() failure returns the slot to idle_slots. */
+static void test_program_error_recovery(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 2);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 3);
+	struct blk_crypto_keyslot *slot0, *slot1, *slot;
+
+	/* Program keys 0 and 1, then release them so slot0 is LRU. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot0),
+			BLK_STS_OK);
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot1),
+			BLK_STS_OK);
+	blk_crypto_put_keyslot(slot0);
+	blk_crypto_put_keyslot(slot1);
+
+	/* Inject an error when reprogramming slot0 for key 2. */
+	tp->program_err = -EIO;
+	KUNIT_EXPECT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[2], &slot),
+			BLK_STS_IOERR);
+	KUNIT_EXPECT_NULL(test, slot);
+
+	/* Key 0 was unlinked before programming, and key 2 wasn't published. */
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[2]));
+
+	/* The empty slot0 must be returned to the front of idle_slots. */
+	tp->program_err = 0;
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[2], &slot),
+			BLK_STS_OK);
+	KUNIT_EXPECT_PTR_EQ(test, slot, slot0);
+	KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[blk_crypto_keyslot_index(slot0)],
+			    &keys[2]);
+	blk_crypto_put_keyslot(slot);
+
+	/* Key 1 must still be intact in slot1. */
+	slot = blk_crypto_try_get_keyslot(&tp->profile, &keys[1]);
+	KUNIT_ASSERT_PTR_EQ(test, slot, slot1);
+	blk_crypto_put_keyslot(slot);
+}
+
+/* Test key eviction for unprogrammed, programmed, and failing evictions. */
+static void test_evict_key(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 1);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 2);
+	struct blk_crypto_keyslot *slot;
+
+	/* Evicting a key that is not in any slot is a no-op. */
+	KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, &keys[0]),
+			0);
+	KUNIT_EXPECT_EQ(test, tp->evict_calls, 0U);
+
+	/* Program key 0, release it, then evict it. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot),
+			BLK_STS_OK);
+	blk_crypto_put_keyslot(slot);
+
+	KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, &keys[0]),
+			0);
+	KUNIT_EXPECT_EQ(test, tp->evict_calls, 1U);
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[0]));
+	KUNIT_EXPECT_NULL(test, tp->hw_slots[blk_crypto_keyslot_index(slot)]);
+
+	/* The evicted slot must be reusable for a new key. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot),
+			BLK_STS_OK);
+	blk_crypto_put_keyslot(slot);
+
+	/* Even if keyslot_evict() fails, the key must be unlinked. */
+	tp->evict_err = -EIO;
+	KUNIT_EXPECT_EQ(test, __blk_crypto_evict_key(&tp->profile, &keys[1]),
+			-EIO);
+	KUNIT_EXPECT_EQ(test, tp->evict_calls, 2U);
+	KUNIT_EXPECT_NULL(test,
+			  blk_crypto_try_get_keyslot(&tp->profile, &keys[1]));
+
+	/* The slot must still be reusable after a failed eviction. */
+	tp->evict_err = 0;
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot),
+			BLK_STS_OK);
+	blk_crypto_put_keyslot(slot);
+}
+
+/* Test reprogramming all currently mapped keyslots after a hardware reset. */
+static void test_reprogram_all_keys(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 4);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 2);
+	struct blk_crypto_keyslot *slot0, *slot1;
+	unsigned int idx0, idx1;
+
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot0),
+			BLK_STS_OK);
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot1),
+			BLK_STS_OK);
+	idx0 = blk_crypto_keyslot_index(slot0);
+	idx1 = blk_crypto_keyslot_index(slot1);
+	blk_crypto_put_keyslot(slot0);
+	blk_crypto_put_keyslot(slot1);
+
+	/* Simulate hardware reset wiping all slots. */
+	memset(tp->hw_slots, 0, sizeof(tp->hw_slots));
+	tp->program_calls = 0;
+
+	blk_crypto_reprogram_all_keys(&tp->profile);
+
+	KUNIT_EXPECT_EQ(test, tp->program_calls, 2U);
+	KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[idx0], &keys[0]);
+	KUNIT_EXPECT_PTR_EQ(test, tp->hw_slots[idx1], &keys[1]);
+}
+
+struct waiter_ctx {
+	struct blk_crypto_profile *profile;
+	const struct blk_crypto_key *key;
+	struct blk_crypto_keyslot *slot;
+	blk_status_t status;
+	struct completion started;
+	struct completion done;
+};
+
+static int waiter_thread_fn(void *data)
+{
+	struct waiter_ctx *ctx = data;
+
+	complete(&ctx->started);
+	ctx->status =
+		blk_crypto_get_keyslot(ctx->profile, ctx->key, &ctx->slot);
+	complete(&ctx->done);
+	return 0;
+}
+
+/* Test blocking when all slots are busy and waking up when one is released. */
+static void test_wait_for_idle_slot(struct kunit *test)
+{
+	struct test_crypto_profile *tp = test_profile_create(test, 2);
+	struct blk_crypto_key *keys = test_alloc_keys(test, 3);
+	struct blk_crypto_keyslot *slot0, *slot1;
+	struct waiter_ctx ctx = {
+		.profile = &tp->profile,
+		.key = &keys[2],
+	};
+	struct task_struct *task;
+
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+
+	/* Occupy both slots. */
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[0], &slot0),
+			BLK_STS_OK);
+	KUNIT_ASSERT_EQ(test,
+			blk_crypto_get_keyslot(&tp->profile, &keys[1], &slot1),
+			BLK_STS_OK);
+
+	/* Spawn a waiter that must block until a slot is released. */
+	task = kthread_run(waiter_thread_fn, &ctx, "blk_crypto_waiter");
+	if (IS_ERR(task)) {
+		blk_crypto_put_keyslot(slot0);
+		blk_crypto_put_keyslot(slot1);
+		KUNIT_FAIL_AND_ABORT(test, "kthread_run failed: %pe", task);
+	}
+	wait_for_completion(&ctx.started);
+	msleep(20);
+	KUNIT_EXPECT_FALSE(test, completion_done(&ctx.done));
+
+	/* Releasing slot0 should wake the waiter and let it program key 2. */
+	blk_crypto_put_keyslot(slot0);
+	wait_for_completion(&ctx.done);
+	blk_crypto_put_keyslot(slot1);
+	KUNIT_ASSERT_EQ(test, ctx.status, BLK_STS_OK);
+	KUNIT_ASSERT_NOT_NULL(test, ctx.slot);
+	KUNIT_EXPECT_PTR_EQ(test, ctx.slot, slot0);
+	KUNIT_EXPECT_PTR_EQ(test,
+			    tp->hw_slots[blk_crypto_keyslot_index(ctx.slot)],
+			    &keys[2]);
+
+	blk_crypto_put_keyslot(ctx.slot);
+}
+
+struct stress_ctx {
+	struct test_crypto_profile *tp;
+	struct blk_crypto_key *keys;
+	unsigned int num_active_keys;
+	unsigned int num_evict_keys;
+	unsigned long end_jiffies;
+	bool stop;
+	atomic_t errors;
+	atomic_t evict_busy_errors;
+};
+
+struct stress_worker {
+	struct stress_ctx *ctx;
+	unsigned int id;
+	struct completion done;
+};
+
+static int stress_reader_fn(void *data)
+{
+	struct stress_worker *w = data;
+	struct stress_ctx *ctx = w->ctx;
+	struct blk_crypto_profile *profile = &ctx->tp->profile;
+	struct rnd_state rng;
+	unsigned int iters = 0;
+
+	prandom_seed_state(&rng, w->id + 1);
+
+	while (!READ_ONCE(ctx->stop) &&
+	       time_before(jiffies, ctx->end_jiffies)) {
+		const struct blk_crypto_key *key;
+		struct blk_crypto_keyslot *slot;
+		unsigned int idx;
+		u32 r = prandom_u32_state(&rng);
+
+		if (!(++iters & 0xff))
+			cond_resched();
+
+		key = &ctx->keys[(r >> 1) % ctx->num_active_keys];
+
+		if (r & 1) {
+			slot = blk_crypto_try_get_keyslot(profile, key);
+			if (!slot)
+				continue;
+		} else {
+			if (blk_crypto_get_keyslot(profile, key, &slot) !=
+			    BLK_STS_OK) {
+				atomic_inc(&ctx->errors);
+				break;
+			}
+		}
+
+		/*
+		 * While holding a slot reference, the hardware slot must remain
+		 * programmed with our exact key.
+		 */
+		idx = blk_crypto_keyslot_index(slot);
+		if (READ_ONCE(ctx->tp->hw_slots[idx]) != key)
+			atomic_inc(&ctx->errors);
+
+		blk_crypto_put_keyslot(slot);
+	}
+
+	complete(&w->done);
+	return 0;
+}
+
+static int stress_evictor_fn(void *data)
+{
+	struct stress_worker *w = data;
+	struct stress_ctx *ctx = w->ctx;
+	struct blk_crypto_profile *profile = &ctx->tp->profile;
+	unsigned int i = 0;
+
+	while (!READ_ONCE(ctx->stop) &&
+	       time_before(jiffies, ctx->end_jiffies)) {
+		const struct blk_crypto_key *key =
+			&ctx->keys[ctx->num_active_keys +
+				   (i++ % ctx->num_evict_keys)];
+		struct blk_crypto_keyslot *slot;
+		int err;
+
+		if (!(i & 0xff))
+			cond_resched();
+
+		if (blk_crypto_get_keyslot(profile, key, &slot) != BLK_STS_OK) {
+			atomic_inc(&ctx->errors);
+			break;
+		}
+		blk_crypto_put_keyslot(slot);
+
+		/*
+		 * No other thread uses evict keys, so __blk_crypto_evict_key()
+		 * must wait for any speculative RCU reader reference and never
+		 * fail with -EBUSY.
+		 */
+		err = __blk_crypto_evict_key(profile, key);
+		if (err) {
+			if (err == -EBUSY)
+				atomic_inc(&ctx->evict_busy_errors);
+			else
+				atomic_inc(&ctx->errors);
+			break;
+		}
+	}
+
+	complete(&w->done);
+	return 0;
+}
+
+/* Stress-test concurrent RCU lookups, reprogramming, and key eviction. */
+static void test_concurrent_rcu_lookup_and_evict(struct kunit *test)
+{
+	const unsigned int num_readers = 4;
+	const unsigned int num_workers = num_readers + 1;
+	const unsigned int num_active_keys = 8;
+	const unsigned int num_evict_keys = 4;
+	struct test_crypto_profile *tp = test_profile_create(test, 3);
+	struct stress_ctx ctx = {
+		.tp = tp,
+		.keys = test_alloc_keys(test, num_active_keys + num_evict_keys),
+		.num_active_keys = num_active_keys,
+		.num_evict_keys = num_evict_keys,
+		.end_jiffies = jiffies + msecs_to_jiffies(100),
+	};
+	struct stress_worker *workers;
+	unsigned int i, started = 0;
+	int spawn_err = 0;
+
+	workers =
+		kunit_kcalloc(test, num_workers, sizeof(*workers), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, workers);
+
+	for (i = 0; i < num_workers; i++) {
+		struct task_struct *task;
+
+		workers[i].ctx = &ctx;
+		workers[i].id = i;
+		init_completion(&workers[i].done);
+		if (i < num_readers)
+			task = kthread_run(stress_reader_fn, &workers[i],
+					   "blk_crypto_rd_%u", i);
+		else
+			task = kthread_run(stress_evictor_fn, &workers[i],
+					   "blk_crypto_evict");
+		if (IS_ERR(task)) {
+			spawn_err = PTR_ERR(task);
+			WRITE_ONCE(ctx.stop, true);
+			break;
+		}
+		started++;
+	}
+
+	for (i = 0; i < started; i++)
+		wait_for_completion(&workers[i].done);
+
+	KUNIT_ASSERT_EQ(test, spawn_err, 0);
+	KUNIT_EXPECT_EQ(test, atomic_read(&ctx.errors), 0);
+	KUNIT_EXPECT_EQ(test, atomic_read(&ctx.evict_busy_errors), 0);
+}
+
+static struct kunit_case blk_crypto_profile_test_cases[] = {
+	KUNIT_CASE(test_basic_get_put_and_reuse),
+	KUNIT_CASE(test_lru_reprogramming),
+	KUNIT_CASE(test_single_slot_profile),
+	KUNIT_CASE(test_zero_slot_profile),
+	KUNIT_CASE(test_program_error_recovery),
+	KUNIT_CASE(test_evict_key),
+	KUNIT_CASE(test_reprogram_all_keys),
+	KUNIT_CASE(test_wait_for_idle_slot),
+	KUNIT_CASE(test_concurrent_rcu_lookup_and_evict),
+	{}
+};
+
+static struct kunit_suite blk_crypto_profile_test_suite = {
+	.name = "blk_crypto_profile",
+	.test_cases = blk_crypto_profile_test_cases,
+};
+
+kunit_test_suite(blk_crypto_profile_test_suite);
-- 
2.98.0.rc0.2.g460126620f



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
