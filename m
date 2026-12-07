Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97913606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Pvg8n1os;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dds0k83y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VQA+7Jy8;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9zz9F8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+LLVBk06hX8SsEnBBqNZYioQnSHsmEJ0zsloPv/pfL0=; b=Pvg8n1osVopm5YskZxqiZPHSgk
	ukNpZC3hMrVCeejbVZioTqP0EuvwHcTKxUmiGEJqCtPULaSnoBKWVIXJtynnY9kyBsc+R9n9bTDKO
	5TPfYQMNwTet7oIvahpfTD1i7ZA2lgv7+tPYMYGd9PuQBHrpjD4D0y4SbFs4FTYzqkVY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaNjO-000000004m1-0D6R;
	Mon, 07 Dec 2026 01:41:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xaNjM-000000004lv-48Ao
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 01:41:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TYsHs0rQeAoaka4Mg5u/pxEFfJmheNsF7lXt2wILrC0=; b=dds0k83yXsF9Cfzj0T8f4t5OQ+
 ORB/9VM2LKUDKFe0TUMat5a5j62eqgaCpy8LRVMiln/8XZQjdHWRaKJTe/QvXfpGp5cbUSiUbjUVD
 CGag/1YDAZev0A+iucNu9CRi5hV+DcqnlyKNmFZlEQUzctXn6ou9ikMlThW28Ff0194k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TYsHs0rQeAoaka4Mg5u/pxEFfJmheNsF7lXt2wILrC0=; b=VQA+7Jy8Qbj7KCwXd3+u5W93+K
 Ppe3xw7iXWYjmjD9Crap61c67udQg20Uz+4xwkGWW/E7a1CDXq5osCpL4qTBL9GfRdsC0OsBINTHc
 gq5TsPSfT8X0QktK5WrrMWLxJm4usvV+0bwgF0xJWMo7T3IhSPir+WEIcxUpz8T/LYNU=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaNjM-000000001Fh-1h6b
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 01:41:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BEFB860E24
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 01:41:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5401F00A10;
 Mon,  7 Dec 2026 01:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796607682;
 bh=TYsHs0rQeAoaka4Mg5u/pxEFfJmheNsF7lXt2wILrC0=;
 h=From:To:Cc:Subject:Date;
 b=U9zz9F8Ryb/HIympooRPWMEP+vq75HFoc91yGK8TryIq0rdw7Z+2MXAyRkaoRKW4s
 y5UE4VvabktXXoFb+OL3XAO3Aw9c4AaJfwl6ZS1/oMY9/+n6HnBz2YeYEVb+4yFRSu
 EmGLR5xk3ZKeouh20xY459Mn/800scEDvFZeQ2Ng304+6S3HwW2oYZeEUDfA/pRbsH
 +0OEZon8jMztHUxXmpF97g2Zob2XdcsuINtCwFuXexf45he4wuuP5yi3Lw896TiOc/
 8qOh4kzTjZ8EL3IxXW+/f6BbkDe9Y1RHr/Z1idI5qNd4aHDlhJXzWIKAM9qpJgRuph
 DH5WdFdWSvUnw==
To: linux-fscrypt@vger.kernel.org
Date: Sun,  6 Dec 2026 17:40:39 -0800
Message-ID: <20261207014039.68041-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaNjM-000000001Fh-1h6b
Subject: [f2fs-dev] [PATCH] fscrypt: Don't allow test_dummy_encryption to
 create v1 casefolded dirs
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
Cc: Eric Biggers <ebiggers@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Directories that are encrypted with a v1 encryption policy cannot be
casefolded.

Normally, that's already enforced:

- FS_IOC_SET_ENCRYPTION_POLICY fails if it's used to try to set a v1
  encryption policy on a casefolded directory.

- FS_IOC_SETFLAGS fails if it's used to try to enable casefolding on a
  directory encrypted with a v1 encryption policy.

However, the "test_dummy_encryption=v1" mount option bypasses the above
checks.  With test_dummy_encryption, all new files, directories, and
symlinks on the filesystem get automatically encrypted using the test
dummy policy.  If a subdirectory is created in a pre-existing
unencrypted casefolded directory, the resulting subdirectory inherits
both the casefolded flag and the test dummy v1 policy.

That makes the 'WARN_ON_ONCE(!ci->ci_dirhash_key_initialized);' in
fscrypt_fname_siphash() reachable.  (SipHash is also done with an
all-zeroes key instead of a key derived from the test dummy key.)

Of course, this only matters if the test_dummy_encryption mount option
is used.  That option is only for testing and isn't used in production.

Nevertheless, fix it by rejecting this combination in
fscrypt_prepare_new_inode().

Fixes: aa408f835d02 ("fscrypt: derive dirhash key for casefolded directories")
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 fs/crypto/keysetup.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/crypto/keysetup.c b/fs/crypto/keysetup.c
index 1b64eb12ea3e4..37ca45f27c553 100644
--- a/fs/crypto/keysetup.c
+++ b/fs/crypto/keysetup.c
@@ -754,6 +754,7 @@ int fscrypt_prepare_new_inode(struct inode *dir, struct inode *inode,
 {
 	const union fscrypt_policy *policy;
 	u8 nonce[FSCRYPT_FILE_NONCE_SIZE];
+	bool need_dirhash_key;
 
 	policy = fscrypt_policy_to_inherit(dir);
 	if (policy == NULL)
@@ -776,12 +777,24 @@ int fscrypt_prepare_new_inode(struct inode *dir, struct inode *inode,
 	    !S_ISLNK(inode->i_mode))
 		return 0;
 
+	need_dirhash_key = IS_CASEFOLDED(dir) && S_ISDIR(inode->i_mode);
+
+	if (need_dirhash_key && policy->version == FSCRYPT_POLICY_V1) {
+		/*
+		 * Normally this case was already rejected.  However,
+		 * "test_dummy_encryption=v1" bypasses the normal checks.
+		 */
+		fscrypt_warn(
+			dir,
+			"v1 policies can't be used on casefolded directories");
+		return -EINVAL;
+	}
+
 	*encrypt_ret = true;
 
 	get_random_bytes(nonce, FSCRYPT_FILE_NONCE_SIZE);
 	return fscrypt_setup_encryption_info(inode, policy, nonce,
-					     IS_CASEFOLDED(dir) &&
-					     S_ISDIR(inode->i_mode));
+					     need_dirhash_key);
 }
 EXPORT_SYMBOL_GPL(fscrypt_prepare_new_inode);
 

base-commit: 922335a27f332d2576a08c8befa17643b3521050
-- 
2.98.0.rc0.2.g460126620f



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
