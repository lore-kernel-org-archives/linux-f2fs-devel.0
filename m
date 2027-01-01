Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808B4606A690
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gx/EDqYi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d5aZRDgQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O5v7SpBc;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNWZtLg+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=2yKZMLfpLA+oGyZ9pPuw9YtWgfkMqi+LI9r4G75WLtk=; b=gx/EDqYi2DYR17nyTPYfj1GNx+
	gE0lDnxN3hNAgYpk8VD1SfwG6pOPsOWyWHf1y3wpXflpMtmyEQg0m4AhOGbCrOUzbcHHqMGasYxlH
	0PxALU2z2GxO8prNiI2ihAYWU0iYTDpsv5kAfSRfqTLaTxorxEPjazz11pX4IQ3CpgUA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjb0X-000000007Hi-0wco;
	Fri, 01 Jan 2027 11:41:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <karimjobeily@gmail.com>) id 1xjb0U-000000007HU-3xyD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=; b=d5aZRDgQ12YokQzNkCzm/suPdO
 jhKbtqPbIGjnHRW7EDFpj2W1zoDEhAvQh97yc5kPL54FRBSI5xcS+sS0SGQMjQ8uO4q2JZYrdt2K1
 wyJlhGXNHH89QzIsnymczmIcBMnaGhhcKbTpSxRQ3SfcGPmUf1u63wwhsYgXUDP8XfhA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=; b=O5v7SpBcBBCKl5zEUlZPfyZZRc
 0PNaGrtgo03+zBZCuT5yrREURyi/pq9yFMG7gsUaQJ9A8OGU7e+/UYWsFO3rBAxp4VR5t7Go30Vuv
 648nSPWoc69/E1dVttulb+GbhF+Lt3OTICA0JNuckM2+o26uBAfastLu2HiVt9OLpOSQ=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjb0T-000000008GP-3aBi
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:14 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so59983045e9.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 03:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798803667; x=1799408467; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=;
 b=oNWZtLg+Ephg7AqGLo/Mptez7jjGzS6WJaEJPUKGyKWlGanMosy59anAkWGwxIK6PB
 HqHMl1F5T9Z4qSrL2XKImkQRH6cWORwqoL//rxmTxUSIOU+HIiPQWE9mbYVBYWlBChyj
 Yf5G+3RuaAINI0MUTbsxgh2mdzSzDkZ+l+I3j9c+tzsO1RYHn+3z+pMDmmnQCIRiZQIz
 ZdVFT3VFs9S2TNa6raPxBgiNpeUxKq6x5vkQHOjOLU0ryH391FyVSf5ogRLrTFF2Vow/
 mM5viXWWOwWTF5GCcYDYFKed6QHWlLdios8qDGT9qoeJkq2x/5sHa5NFasiugGJSGvQk
 lvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798803667; x=1799408467;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=;
 b=myafWpBw60guggMtllYxUmdrVdx2tyasTLF7BZmt09tXcrKBS7aO6sOXCVNF4V/NM0
 en/Np/ic2HpN6P2SJ5gFbgsIgH+xrGage3czC6NFb1wX/lSYw7SWCy1Vb8hPcw/PLlsZ
 qFvo5bKQkCSl1MaTn4mkQqyaVDqaORoCCXkTJNN1kPtRauWPTgKoGqiG2Enexhoe/+kU
 9FGNvqVvnb0Qkjh+0UnFruWn7kStkDkRe8fL/vONJyaWNhcyYDcQJDXjKqe2U68va6Hh
 8ovZGEvzOBLo62Mpgew+n19FyFW8epl9JlTxZyq07TR+lMew4KYE94K1n64DoftzJ4Ek
 eNYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHdVS7n5QcPfHa5soSsnpvLziYuNOl+28j+ZoMGgRuSYiJJUtfhTTJl5cJmH0oV+sEPwGu+OlOiUbQs4hY8sJiW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFsCSWPaqC/sBAVW9J0Pojpd8LTXYc1ZqtvrjvojnYoYWIenWcs
 3Q8GskEsWvbfc+30HZJmiRY/0HY+KSGgbDrFRCBHSxfLAgse51AWa3bElNa7Jpyu
X-Gm-Gg: AZFdTZd7QPx7KPfUfzdizM6SjeV7Y27qDrTMV9LWFcONBmQbvyeignPT/FhG9vs0Ek5
 xLM/7e43U1DMnoAiPui0OR6B6cvpumk3I2EVXYPl8/1tTNHECoAHHhDyA0QCi73ZMaWql4/7Jlq
 /n/6aTPuBMHXwPSyqNaQJNTgcQHpyfVQzWItyh8GRz3z+sDDt1ujD1TZ5JLynAfQ4yAtRQzN3yo
 I39jXL5OQfN3gzaKLzzCLGUk4PslS/gFfilIAyzSmCjAzM1xqmxwXj8eHM9KUVaaKjm0U37+40l
 91W8sdA7hkPvtFx1H+/bD63tP7B4kjiAc7J1Xd238wEkBpqB+/w8wR+puNDA3uqKePMs3xZw19Y
 0Lus+i196XFmS0lER9G7nf8+abGx6LrdWj+SjUDpqhnUrpugQLDGlcpNZRYK077b3DJJ/VoEy2B
 WoqIeSbwJlIpoX7d2e3be0tMV6kj7huGLt6AqCF39opL6hk5yab1AKhhyltgIclKa+CFwkmL/Ym
 BIrXIdPwFD3UBs0eCbOsCFlH5rnRR8hlpnhRtm+MTEgBBSJ2ssb2bJ4U/ZzH6bWmuI/jLZrXgOk
 /8o7pkOmbgXeSWIyHEyezzwGfV65i7CRTPE=
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdcf8cc5f5mr530320155e9.19.1798803667260; 
 Fri, 01 Jan 2027 03:41:07 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm60496586f8f.32.2027.01.01.03.41.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 03:41:06 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: fstests@vger.kernel.org
Date: Fri,  1 Jan 2027 13:40:59 +0200
Message-ID: <20270101114059.455147-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjb0T-000000008GP-3aBi
Subject: [f2fs-dev] [PATCH] generic: test fsync after shrinking and
 extending a large file
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Zorro Lang <zlang@kernel.org>, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

generic/101 tests that the range which a truncate cut off reads back as
zeros after "truncate down, truncate up, fsync, power failure".  Its
files are 125K and 253K large.  f2fs addresses the first blocks of a
file (873 with the default options) from the inode block, so these
files have no other node block, and the test does not see that f2fs
roll-forward recovery brings back the node blocks that a truncate
removed, with the old data they point to.

Add the same test with 64M files.  Also test a file that is only shrunk
before the power failure and extended after it.

On f2fs this fails without the kernel patch "f2fs: write a checkpoint
in fsync after a node block is removed" and passes with it:

    File foo content after log replay:
    0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
    *
    0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
    *
   +3575808 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
   +*
    67108864

It passes on ext4, xfs and btrfs.

An AI coding assistant (Claude) was used to write this test.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
The kernel patch is on linux-f2fs-devel ("f2fs: write a checkpoint in
fsync after a node block is removed").  I will send the commit id for
_fixed_by_kernel_commit when it is merged.

816 is the next free number in my tree, please renumber as needed.

Tested on f69035c81d74 with 4K blocks: f2fs fails without the kernel
patch and passes with it; ext4, xfs and btrfs pass.  It takes 3 to 8
seconds in my virtual machine where generic/101 takes 4 to 7, and 45 to
60 in a slower one where generic/101 takes 25.

 tests/generic/816     | 74 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out | 19 +++++++++++
 2 files changed, 93 insertions(+)
 create mode 100755 tests/generic/816
 create mode 100644 tests/generic/816.out

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 0000000..980cde1
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,74 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2027 Karim Al Houssam al Jobeily.  All Rights Reserved.
+#
+# FS QA Test No. 816
+#
+# Test that if we shrink a large file, extend it again and fsync it, the range
+# that was cut off reads back as zeros after a power failure.  Also test that a
+# large file which was shrunk and fsynced does not get its old data back when
+# it is extended after the power failure.
+#
+# This is the scenario of generic/101 with files that are large enough for
+# their blocks to be mapped through more than one level of metadata blocks.
+# f2fs replayed the removal of single block addresses, but not the removal of
+# whole node blocks, so the old data came back.
+#
+. ./common/preamble
+_begin_fstest auto quick metadata log shutdown
+
+. ./common/filter
+
+_require_scratch
+_require_scratch_shutdown
+_require_metadata_journaling $SCRATCH_DEV
+
+[ "$FSTYP" = "f2fs" ] && _fixed_by_kernel_commit xxxxxxxxxxxx \
+	"f2fs: write a checkpoint in fsync after a node block is removed"
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+
+size=$((64 * 1024 * 1024))
+
+# Create our test files and make sure everything is durably persisted.
+for f in foo bar baz; do
+	$XFS_IO_PROG -f -c "pwrite -S 0xaa -b 1M 0 $size" \
+		$SCRATCH_MNT/$f >> $seqres.full
+done
+_scratch_sync
+
+# Shrink foo and extend it to the size it had before.  We expect the first 64Kb
+# to have the value 0xaa and all the rest to have the value 0x00.
+$XFS_IO_PROG -c "truncate 64K" \
+	     -c "truncate $size" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/foo
+
+# Shrink bar to 0 and write its last 64Kb.  We expect all bytes before them to
+# have the value 0x00.
+$XFS_IO_PROG -c "truncate 0" \
+	     -c "pwrite -S 0xbb $((size - 65536)) 64K" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/bar >> $seqres.full
+
+# Only shrink baz.  It is extended after the power failure.
+$XFS_IO_PROG -c "truncate 64K" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/baz
+
+_scratch_shutdown
+_scratch_cycle_mount
+
+$XFS_IO_PROG -c "truncate $size" $SCRATCH_MNT/baz
+
+echo "File foo content after log replay:"
+od -A d -t x1 $SCRATCH_MNT/foo
+
+echo "File bar content after log replay:"
+od -A d -t x1 $SCRATCH_MNT/bar
+
+echo "File baz content after log replay and extension:"
+od -A d -t x1 $SCRATCH_MNT/baz
+
+_exit 0
diff --git a/tests/generic/816.out b/tests/generic/816.out
new file mode 100644
index 0000000..fd13c29
--- /dev/null
+++ b/tests/generic/816.out
@@ -0,0 +1,19 @@
+QA output created by 816
+File foo content after log replay:
+0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
+*
+0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67108864
+File bar content after log replay:
+0000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67043328 bb bb bb bb bb bb bb bb bb bb bb bb bb bb bb bb
+*
+67108864
+File baz content after log replay and extension:
+0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
+*
+0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67108864
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
