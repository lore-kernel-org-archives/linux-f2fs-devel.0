Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841D0606A331
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R8eCuPxD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y+Z2DUtQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jRiPkLAY;
	dkim=neutral header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY;
	dkim=neutral header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=IywFrhOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oOMRyVRbD608BgLaVR76nRlo/vt13RpTIc/Rn88yk1E=; b=R8eCuPxDIHCKrAHbQfh24RGKCr
	x3dmQarSZoiYmyMwUXOWbzr76P48Dcc/51OgXm47p/fx+gGHdGCYdK/szz4XhMtyMTDiNwIjv4U7L
	5E54+33wUms7sY4ReY15KcJuEWQYchUpFF2bEqTyNismzu4ioGfavk3xhRarNuAkCl38=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc0Ch-0000000035Q-0jdX;
	Fri, 11 Dec 2026 12:58:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <neelx@suse.com>) id 1xc0CW-0000000035C-0jzD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:58:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=; b=Y+Z2DUtQDFz8BUSbT417d2jDwa
 TEjSQIEXPAG1Hu/GAagfailqzfS23RGYxv2vXyEa9HKncO2sbmIls9Vv+975Zuzln9Q/m6zk2PQ4g
 ibnOmisKUQCtvKiwY/+JrPsSO/Q/12E9EKW9mLN17wsv0qS3ZEi/hs0OC5WUVg0CLGcI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=; b=jRiPkLAYi55fistsvNZRrzTBA7
 7TFm0DMM6Jv4XSS3rpR1WgFTEO/nVm6K8qIPYN2L4RbBs0vgCwSf7mLyaaUEuv7hu3uzQfT4eVVh3
 8O2u9bysK2z+eel0aT/5LqhVJKR7MXWKYA3szY8pINiXBHbYTfQZKm0T0PC2mPtLQeuc=;
Received: from smtp-out2.suse.de ([195.135.223.131])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0CU-000000000PB-1B0T
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:58:16 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 921D61FD30;
 Fri, 11 Dec 2026 12:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1796992914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=;
 b=IywFrhOYoGt4BwFzTYbFEcL2KqXNfIa4ExaTeGpKmOUURXEa4ncn4DQcqBsIFQ0CHStDxr
 pxM7KfKebsWBaJsac2UWLQRqH6f7neOtpGj5E31nJkwcRWGYOcC9V9+Vx8O8U2NRQnfvXX
 vAV7WV5hR25+zQx1UeFBjyJASApi3eA=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1796992914; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=PViX7Kw8Sxb3gThAMmX+pSzsVyN28EIgWt7086hjhXU=;
 b=IywFrhOYoGt4BwFzTYbFEcL2KqXNfIa4ExaTeGpKmOUURXEa4ncn4DQcqBsIFQ0CHStDxr
 pxM7KfKebsWBaJsac2UWLQRqH6f7neOtpGj5E31nJkwcRWGYOcC9V9+Vx8O8U2NRQnfvXX
 vAV7WV5hR25+zQx1UeFBjyJASApi3eA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5BA5F134B2;
 Fri, 11 Dec 2026 12:41:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id pF7rDJLvG2uEFgAAD6G6ig
 (envelope-from <neelx@suse.com>); Fri, 11 Dec 2026 12:41:54 +0000
To: Eric Biggers <ebiggers@kernel.org>,
	linux-fscrypt@vger.kernel.org
Date: Fri, 11 Dec 2026 13:41:33 +0100
Message-ID: <20261211124133.758578-1-neelx@suse.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; DKIM_SIGNED(0.00)[suse.com:s=susede1];
 RCPT_COUNT_FIVE(0.00)[6]; RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc0CU-000000000PB-1B0T
Subject: [f2fs-dev] [PATCH] fscrypt: Don't limit filesystem to 8 devices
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
 fs/crypto/block.c       | 59 +++++++++++++++++++++++------------------
 fs/f2fs/super.c         | 31 +++++++++-------------
 include/linux/fscrypt.h | 21 ++++++++-------
 3 files changed, 57 insertions(+), 54 deletions(-)

diff --git a/fs/crypto/block.c b/fs/crypto/block.c
index 67df7cdbacaa..c181b05bb6a2 100644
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
@@ -75,6 +65,37 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
 	}
 }
 
+static int fscrypt_for_devices(struct super_block *sb,
+			       const struct blk_crypto_key *blk_key,
+			       struct fscrypt_mode *mode,
+			       fscrypt_device_key_func device_key_func)
+{
+	if (sb->s_cop->for_devices)
+		return sb->s_cop->for_devices(sb, blk_key, mode, device_key_func);
+	return device_key_func(sb->s_bdev, blk_key, mode);
+}
+
+static int fscrypt_start_using_key(struct block_device *dev,
+				   const struct blk_crypto_key *blk_key,
+				   void *mode)
+{
+	int err = blk_crypto_start_using_key(dev, blk_key);
+
+	if (err)
+		return err;
+
+	fscrypt_log_blk_crypto_impl(mode, dev, blk_key);
+	return 0;
+}
+
+static int fscrypt_evict_key(struct block_device *dev,
+			     const struct blk_crypto_key *blk_key,
+			     void *mode)
+{
+	blk_crypto_evict_key(dev, blk_key);
+	return 0;
+}
+
 int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 				     const u8 *key_bytes, size_t key_size,
 				     bool is_hw_wrapped,
@@ -87,9 +108,6 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	enum blk_crypto_key_type key_type = is_hw_wrapped ?
 		BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
 	struct blk_crypto_key *blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 	int err;
 
 	if (is_hw_wrapped && !inlinecrypt) {
@@ -118,13 +136,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
 	}
 
 	/* Start using blk-crypto on all the filesystem's block devices. */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++) {
-		err = blk_crypto_start_using_key(devs[i], blk_key);
-		if (err)
-			break;
-		fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
-	}
+	err = fscrypt_for_devices(sb, blk_key, mode, fscrypt_start_using_key);
 	if (err) {
 		if (err == -EOPNOTSUPP && is_hw_wrapped)
 			fscrypt_err(
@@ -148,9 +160,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 				      struct fscrypt_prepared_key *prep_key)
 {
 	struct blk_crypto_key *blk_key = prep_key->blk_key;
-	struct block_device *devs[FSCRYPT_MAX_DEVICES];
-	unsigned int num_devs;
-	unsigned int i;
 
 	if (!blk_key)
 		return;
@@ -159,9 +168,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
 	 * Evict the key from all the filesystem's block devices.
 	 * This *must* be done before the key is freed.
 	 */
-	num_devs = fscrypt_get_devices(sb, devs);
-	for (i = 0; i < num_devs; i++)
-		blk_crypto_evict_key(devs[i], blk_key);
+	fscrypt_for_devices(sb, blk_key, NULL, fscrypt_evict_key);
 
 	kfree_sensitive(blk_key);
 }
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc2..078f9a006069 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3853,27 +3853,22 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
 	return true;
 }
 
-static unsigned int
-f2fs_get_devices(struct super_block *sb,
-		 struct block_device *devs[FSCRYPT_MAX_DEVICES])
+static int
+f2fs_for_devices(struct super_block *sb,
+		 const struct blk_crypto_key *blk_key,
+		 void *mode,
+		 fscrypt_device_key_func device_key_func)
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
+		return device_key_func(sb->s_bdev, blk_key, mode);
 
-	for (i = 0; i < ndevs; i++)
-		devs[i] = FDEV(i).bdev;
-	return ndevs;
+	for (i = 0; i < sbi->s_ndevs; i++)
+		if ((err = device_key_func(FDEV(i).bdev, blk_key, mode)))
+			return err;
+	return 0;
 }
 
 static const struct fscrypt_operations f2fs_cryptops = {
@@ -3888,7 +3883,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
 	.get_dummy_policy	= f2fs_get_dummy_policy,
 	.empty_dir		= f2fs_empty_dir,
 	.has_stable_inodes	= f2fs_has_stable_inodes,
-	.get_devices		= f2fs_get_devices,
+	.for_devices		= f2fs_for_devices,
 };
 #endif /* CONFIG_FS_ENCRYPTION */
 
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index ecf825cafa6a..815fcef50914 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -52,11 +52,12 @@ struct fscrypt_name {
 /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
 #define FSCRYPT_SET_CONTEXT_MAX_SIZE	40
 
-/* Maximum supported number of block devices per filesystem */
-#define FSCRYPT_MAX_DEVICES	8
-
 #ifdef CONFIG_FS_ENCRYPTION
 
+typedef int (*fscrypt_device_key_func)(struct block_device *dev,
+				       const struct blk_crypto_key *blk_key,
+				       void *mode);
+
 /* Crypto operations for filesystems */
 struct fscrypt_operations {
 	/*
@@ -181,20 +182,20 @@ struct fscrypt_operations {
 	bool (*has_stable_inodes)(struct super_block *sb);
 
 	/*
-	 * Retrieve the list of block devices to which the filesystem may write
-	 * encrypted file contents.
-	 *
-	 * This writes the block_device pointers to @devs and returns the count
-	 * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
+	 * Walk the list of block devices to which the filesystem may write
+	 * encrypted file contents and call the given function on each such
+	 * a device.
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
+		const struct blk_crypto_key *blk_key,
+		void *mode,
+		fscrypt_device_key_func device_key_func);
 };
 
 int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
-- 
2.53.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
