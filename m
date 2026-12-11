Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC26D606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NucwRsEx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d7Ag50K1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PFECUfX8;
	dkim=neutral header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ;
	dkim=neutral header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gnR3lpOQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MiuS6949ZAoum6r8Y0LzQ6EBHFCy9HHymJNTJQ1qaCU=; b=NucwRsExqK/D1Ovcq+6DRcu/1i
	XnDrBEnirGDPd84IlzQYCVhuX6HdgYLGjaVkYVo6MGwgvLQM1eGwH3piykseOm7hkeSOrk1Q2hQWw
	Q14jHAu/FNfjfB1hKgaM4LNUA8D5TeLU6fj3GSrhPK1Tk5ll+TvFfysb4kBZJ/d//PTA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc2l0-000000007Xz-2LTA;
	Fri, 11 Dec 2026 15:42:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <neelx@suse.com>) id 1xc2ke-000000007XV-2xM2
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:41:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=; b=d7Ag50K1h2YisEIYwtT35kV+LP
 1/SAjpCQCBbH3GiJrpvxt68J5RXrFLiO6SLe4sPGX0MZbR3bKzK1UHuwlPO7xvt+au2TY5XyDGzjM
 gTGyTZLQCy3E1+OpK3uPtIpNnLGtzmVxlGQu6HRdAhLRDydH+IjorhbKSrhmfLXSBRJc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=; b=PFECUfX8ueqqQaxWhEdM8r40pU
 t1qtX8qN/xJiGeA0cqwG+Gycx/ifyl6L228h3ohDUgEsrX7EiLwHJlz/vCqh5m1A92fxmeUg0Xnf0
 U/CYRTn+taKKA1j4MUp4SJDGCs4anDz2q918WMp2xng3f3Od3BaB7X/WsPDuWhpBgYPI=;
Received: from smtp-out2.suse.de ([195.135.223.131])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2kd-000000003PF-0kSX
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:41:40 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 480541F7E6;
 Fri, 11 Dec 2026 15:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1797003692; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=;
 b=gnR3lpOQbPHtTnXRWVZ4HgeabxUCOAfy5vWA7HLd31w77ve8UQ7X86M81S2fwoYwDh1VGd
 B8I/MWBgg15QIZuARSXmVwEdvNMOyk9t35QTd1TQJZa+dXGFlnLb9rkFV4u+abIt++YdHi
 67vXrk+PA9CuXC0kf7oITMfg9fI+KTo=
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.com header.s=susede1 header.b=gnR3lpOQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1797003692; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=dhqmJmOhJnn7x822onXEQaNTc3UlZf6IfTde0cyv914=;
 b=gnR3lpOQbPHtTnXRWVZ4HgeabxUCOAfy5vWA7HLd31w77ve8UQ7X86M81S2fwoYwDh1VGd
 B8I/MWBgg15QIZuARSXmVwEdvNMOyk9t35QTd1TQJZa+dXGFlnLb9rkFV4u+abIt++YdHi
 67vXrk+PA9CuXC0kf7oITMfg9fI+KTo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0FCA0132C9;
 Fri, 11 Dec 2026 15:41:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nGNpLqsZHGsjYQAAD6G6ig
 (envelope-from <neelx@suse.com>); Fri, 11 Dec 2026 15:41:31 +0000
To: Eric Biggers <ebiggers@kernel.org>,
	linux-fscrypt@vger.kernel.org
Date: Fri, 11 Dec 2026 16:40:59 +0100
Message-ID: <20261211154059.778777-1-neelx@suse.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
 NEURAL_HAM_SHORT(-0.20)[-0.999]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; TO_MATCH_ENVRCPT_ALL(0.00)[]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 URIBL_BLOCKED(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.com:s=susede1];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
 RCVD_COUNT_TWO(0.00)[2]; RCPT_COUNT_FIVE(0.00)[6];
 DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 480541F7E6
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2kd-000000003PF-0kSX
Subject: [f2fs-dev] [PATCH v2] fscrypt: Don't limit filesystem to 8 devices
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daniel Vacek via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Daniel Vacek <neelx@suse.com>
Cc: linux-fsdevel@vger.kernel.org, Daniel Vacek <neelx@suse.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
fscrypt_get_devices() to get the filesystem's list of block devices,
then iterates over them and calls blk_crypto_start_using_key() or
blk_crypto_evict_key() on each one.

Currently, the block device pointers are placed in a fixed stack array
of 8.  This will be a limitation for btrfs implementation which may
use more than 8 devices.

Instead, let the filesystems iterate over their block devices and call
the given functions themselves.

Signed-off-by: Daniel Vacek <neelx@suse.com>
---
To: Eric Biggers <ebiggers@kernel.org>
To: linux-fscrypt@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net
---
 fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
 fs/f2fs/super.c         | 30 ++++++++-----------
 include/linux/fscrypt.h | 22 +++++++-------
 3 files changed, 63 insertions(+), 54 deletions(-)

diff --git a/fs/crypto/block.c b/fs/crypto/block.c
index 67df7cdbacaa..f953d859e3cf 100644
--- a/fs/crypto/block.c
+++ b/fs/crypto/block.c
@@ -22,16 +22,6 @@
 
 #include "fscrypt_private.h"
 
-static unsigned int
-fscrypt_get_devices(struct super_block *sb,
-		    struct block_device *devs[FSCRYPT_MAX_DEVICES])
-{
-	if (sb->s_cop->get_devices)
-		return sb->s_cop->get_devices(sb, devs);
-	devs[0] = sb->s_bdev;
-	return 1;
-}
-
 static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
 {
 	const struct super_block *sb = ci->ci_inode->i_sb;
@@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
 	}
 }
 
+static int fscrypt_for_devices(struct super_block *sb,
+			       fscrypt_device_key_func device_key_func,
+			       const void *args)
+{
+	if (sb->s_cop->for_devices)
+		return sb->s_cop->for_devices(sb, device_key_func, args);
+	return device_key_func(sb->s_bdev, args);
+}
+
+struct fscrypt_start_using_key_args {
+	const struct blk_crypto_key *blk_key;
+	struct fscrypt_mode *mode;
+};
+
+static int fscrypt_start_using_key(struct block_device *dev,
+				   const void *args)
+{
+	const struct fscrypt_start_using_key_args *my = args;
+	int err = blk_crypto_start_using_key(dev, my->blk_key);
+
+	if (err)
+		return err;
+
+	fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
+	return 0;
+}
+
+static int fscrypt_evict_key(struct block_device *dev,
+			     const void *blk_key)
+{
+	blk_crypto_evict_key(dev, blk_key);
+	return 0;
+}
+
 int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 				     const u8 *key_bytes, size_t key_size,
 				     bool is_hw_wrapped,
@@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	enum blk_crypto_key_type key_type = is_hw_wrapped ?
 		BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
 	struct blk_crypto_key *blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
+	struct fscrypt_start_using_key_args args;
 	int err;
 
 	if (is_hw_wrapped && !inlinecrypt) {
@@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	}
 
 	/* Start using blk-crypto on all the filesystem's block devices. */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++) {
-		err = blk_crypto_start_using_key(devs[i], blk_key);
-		if (err)
-			break;
-		fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
-	}
+	args.blk_key	= blk_key;
+	args.mode	= mode;
+	err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
 	if (err) {
 		if (err == -EOPNOTSUPP && is_hw_wrapped)
 			fscrypt_err(
@@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 				      struct fscrypt_prepared_key *prep_key)
 {
 	struct blk_crypto_key *blk_key = prep_key->blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 
 	if (!blk_key)
 		return;
@@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 	 * Evict the key from all the filesystem's block devices.
 	 * This *must* be done before the key is freed.
 	 */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++)
-		blk_crypto_evict_key(devs[i], blk_key);
+	fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
 
 	kfree_sensitive(blk_key);
 }
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc2..c1a1ca83a7ca 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
 	return true;
 }
 
-static unsigned int
-f2fs_get_devices(struct super_block *sb,
-		 struct block_device *devs[FSCRYPT_MAX_DEVICES])
+static int
+f2fs_for_devices(struct super_block *sb,
+		 fscrypt_device_key_func device_key_func,
+		 const void *args)
 {
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
-	int ndevs;
-	int i;
-
-	static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
+	int i, err;
 
-	if (!f2fs_is_multi_device(sbi)) {
-		devs[0] = sb->s_bdev;
-		return 1;
-	}
-	ndevs = sbi->s_ndevs;
-	if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
-		ndevs = FSCRYPT_MAX_DEVICES;
+	if (!f2fs_is_multi_device(sbi))
+		return device_key_func(sb->s_bdev, args);
 
-	for (i = 0; i < ndevs; i++)
-		devs[i] = FDEV(i).bdev;
-	return ndevs;
+	for (i = 0; i < sbi->s_ndevs; i++)
+		if ((err = device_key_func(FDEV(i).bdev, args)))
+			return err;
+	return 0;
 }
 
 static const struct fscrypt_operations f2fs_cryptops = {
@@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
 	.get_dummy_policy	= f2fs_get_dummy_policy,
 	.empty_dir		= f2fs_empty_dir,
 	.has_stable_inodes	= f2fs_has_stable_inodes,
-	.get_devices		= f2fs_get_devices,
+	.for_devices		= f2fs_for_devices,
 };
 #endif /* CONFIG_FS_ENCRYPTION */
 
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index ecf825cafa6a..004d924f8e5d 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -52,11 +52,11 @@ struct fscrypt_name {
 /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
 #define FSCRYPT_SET_CONTEXT_MAX_SIZE	40
 
-/* Maximum supported number of block devices per filesystem */
-#define FSCRYPT_MAX_DEVICES	8
-
 #ifdef CONFIG_FS_ENCRYPTION
 
+typedef int (*fscrypt_device_key_func)(struct block_device *dev,
+				       const void *args);
+
 /* Crypto operations for filesystems */
 struct fscrypt_operations {
 	/*
@@ -181,20 +181,22 @@ struct fscrypt_operations {
 	bool (*has_stable_inodes)(struct super_block *sb);
 
 	/*
-	 * Retrieve the list of block devices to which the filesystem may write
-	 * encrypted file contents.
-	 *
-	 * This writes the block_device pointers to @devs and returns the count
-	 * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
+	 * Walk the list of block devices to which the filesystem may write
+	 * encrypted file contents and call the given function on each such
+	 * a device.  The given device_key_func() may possibly sleep so any
+	 * for_devices() implementation should call it from preemptible context.
+	 * for_devices() should also return and pass with the first error
+	 * from the device_key_func().
 	 *
 	 * If the filesystem is block-based and can use multiple block devices
 	 * (other than block devices that aren't used for encrypted file
 	 * contents, such as external journal devices), then it must implement
 	 * this function.  Otherwise it's not needed.
 	 */
-	unsigned int (*get_devices)(
+	int (*for_devices)(
 		struct super_block *sb,
-		struct block_device *devs[FSCRYPT_MAX_DEVICES]);
+		fscrypt_device_key_func device_key_func,
+		const void *args);
 };
 
 int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
-- 
2.53.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
