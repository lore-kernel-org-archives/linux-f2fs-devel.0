Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1353F606A688
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U3Tz5ohD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lfnO5JU/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KHGKLC8H;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeJRIyPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JSE99c2li8ansbBffSMa3Z3jYmBbd0wCJNncxp1oM9A=; b=U3Tz5ohDlHDOiRKokRG/FsmexJ
	lkxIJESh9ER5FUS8bf6NvDiaCmaDQC+OW00JnXhGv7f/Y5CFJKoOb6EF2bXxOEhjadqQvexjskYZS
	o8H5dZzERrE2oTQHQXhY11UdYIwnC+cooERXAC03adF7MnjtAOjBXdMiJBOPDMq9t0nY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xipFn-000000003jf-3Gkf;
	Wed, 30 Dec 2026 08:41:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xipFb-000000003jM-3ys1
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:41:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8t+gYJWxE3MlVGkdC+TjD/3d6F3Uo/N2mtQVj9WUKEA=; b=lfnO5JU/1MOnlFGK29pqh0fG3d
 UqZCjLRzvut6Fzk10ggIL5o7xjDa9xpn9emPr0ZP9FC3EQjBLSTiT5vOiwzk94iaLFLVvmk8UDa0c
 GaR6IdgJeJv5XrYkJUeamJIhhvHTP9OZh+gUyPpcdqC54btPrdAUtBDcph5UH2k6cZxg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8t+gYJWxE3MlVGkdC+TjD/3d6F3Uo/N2mtQVj9WUKEA=; b=KHGKLC8HeU1Ot0xW8QjVJdzqnm
 zQwLpLGginlD/mhhgqRUnfYayEr4mIRRHmhH2kBPXBoubz+KCww9dCMsZRCuR0o084J0Ne9QwkIHR
 ib8YepNCed02nUX8hXy1IemTiGBbRqY/47uK4uDxuBl7/61lECpafIc0FBxVxljX5ig4=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xipF5-000000001gN-2NHE
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:41:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA94B618ED;
 Wed, 30 Dec 2026 08:41:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DC91F00AE9;
 Wed, 30 Dec 2026 08:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798620061;
 bh=8t+gYJWxE3MlVGkdC+TjD/3d6F3Uo/N2mtQVj9WUKEA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PeJRIyPgoJSUpTytyQfAfHa707dHEMniQVGhWQXGu+OQUubigoEnmXBgWPgCxCaZ0
 MMsvs5M9yhK5iw34I50VhhngMxT2o4cEpxuzoVYHPgzqbR18HBCZznheFHs6OjoM5W
 AXWqDUV/B8avN2JYx9PpD4M6DpM7SU3a9nFI/Maj2aeQHPjC3KIEjCgW2fKStXt6M/
 DMMKz69i1wyeDq2jMc8EdDKi0WfXNnVT7I1i72qo9J65uwEZ9fa8DgFYP1MOYX6Vf+
 a9UvEub2uY98jkVD4pzkdlmEwhQ3U0hFSLmrJ9/lJ75CllDnHgwQS4RpUEY+mevqYN
 Yuq97NKIsBJeA==
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Date: Wed, 30 Dec 2026 08:40:53 +0000
Message-ID: <20261230084051.3372853-4-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230084051.3372853-3-chao@kernel.org>
References: <20261230084051.3372853-3-chao@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xipF5-000000001gN-2NHE
Subject: [f2fs-dev] [PATCH v2 2/2] fscrypt: don't report errors as policy
 violation in permitted context check
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Xiubo Li <xiubo.li@clyso.com>, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

fscrypt_has_permitted_context() falls back to "forbidden" if it fails to
retrieve encryption context of parent or child, e.g. due to -ENOMEM, then
its callers, e.g. fscrypt_file_open() and ->lookup() of filesystems, will
warn "Inconsistent encryption context" and return -EPERM, so a transient
memory allocation failure will be reported as a permanent encryption policy
violation to userspace.

It was found by f2fs consistency test w/ memory allocation fault injection:

F2FS-fs (vdd): inject slab alloc in f2fs_kmem_cache_alloc of f2fs_get_context+0x28/0x34
fscrypt (vdd, inode 29): Error -12 getting encryption context
F2FS-fs (vdd): Inconsistent encryption contexts: 28/29

Failed to open /mnt/f2fs/atomic_dir/encrypt/f2fs_io/rabort_94.dat: Operation not permitted

Let's introduce fscrypt_check_permitted_context() which returns 0 if
permitted, -EPERM if forbidden, or another -errno code on error, and
convert all callers to it, so that they only warn on and report a real
policy violation, and propagate the real error otherwise.  Access is still
denied on any error:

- fscrypt_file_open(), ->lookup() of ext4/f2fs/ubifs, and
  ceph_atomic_open() return the error, and only warn on -EPERM.
- __fscrypt_prepare_link() and __fscrypt_prepare_rename() map -EPERM to
  -EXDEV as before, and return other errors as is rather than -EXDEV,
  which would make userspace, e.g. mv(1), fall back to copy + unlink.

Return value of the check for each case:

  case                                               before      after
  ---------------------------------------------------------------------
  unencrypted child in encrypted parent              forbidden   -EPERM
  error getting context/policy (e.g. -ENOMEM, -EIO)  forbidden   error
  missing encryption context (e.g. ext4 -ENODATA)    forbidden   error
  unparseable encryption context (ceph -ENOBUFS)     forbidden   error
  both have unrecognized policy                      permitted   0
  only one has unrecognized policy                   forbidden   -EPERM
  different policies                                 forbidden   -EPERM
  same policy                                        permitted   0

Export fscrypt_check_permitted_context() with EXPORT_SYMBOL_GPL() since all
callers are in-tree GPL filesystems, and remove fscrypt_has_permitted_context()
since it has no users left.

Fixes: 9bd8212f981e ("ext4 crypto: add encryption policy and password salt support")
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- Explicitly list missing encryption context (-ENODATA) and unparseable
  ceph encryption context (-ENOBUFS) in the commit message table.
- Mention EXPORT_SYMBOL -> EXPORT_SYMBOL_GPL change in the commit message.
- Drop Cc: stable@vger.kernel.org due to backport conflicts on v6.12/v6.18
  and errno behavior changes for invalid/missing contexts.
- Fix 6 checkpatch --strict parenthesis alignment nits.

 fs/ceph/file.c          | 18 ++++++++++-------
 fs/crypto/hooks.c       | 38 +++++++++++++++++++---------------
 fs/crypto/policy.c      | 45 ++++++++++++++++++++++++-----------------
 fs/ext4/namei.c         | 18 ++++++++++-------
 fs/f2fs/namei.c         | 15 ++++++++------
 fs/ubifs/dir.c          | 15 ++++++++------
 include/linux/fscrypt.h |  8 ++++----
 7 files changed, 93 insertions(+), 64 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 49b6e66d2577..00feca0a5505 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -987,13 +987,17 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 		doutc(cl, "finish_no_open on dn %p\n", dn);
 		err = finish_no_open(file, dn);
 	} else {
-		if (IS_ENCRYPTED(dir) &&
-		    !fscrypt_has_permitted_context(dir, d_inode(dentry))) {
-			pr_warn_client(cl,
-				"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
-				ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
-			err = -EPERM;
-			goto out_req;
+		if (IS_ENCRYPTED(dir)) {
+			err = fscrypt_check_permitted_context(dir,
+							      d_inode(dentry));
+			if (err) {
+				if (err == -EPERM)
+					pr_warn_client(cl,
+						       "Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
+						       ceph_vinop(dir),
+						       ceph_vinop(d_inode(dentry)));
+				goto out_req;
+			}
 		}
 
 		doutc(cl, "finish_open on dn %p\n", dn);
diff --git a/fs/crypto/hooks.c b/fs/crypto/hooks.c
index 149498bdab94..3e636cc18c47 100644
--- a/fs/crypto/hooks.c
+++ b/fs/crypto/hooks.c
@@ -69,12 +69,11 @@ int fscrypt_file_open(struct inode *inode, struct file *filp)
 	rcu_read_unlock();
 
 	dentry_parent = dget_parent(dentry);
-	if (!fscrypt_has_permitted_context(d_inode(dentry_parent), inode)) {
+	err = fscrypt_check_permitted_context(d_inode(dentry_parent), inode);
+	if (err == -EPERM)
 		fscrypt_warn(inode,
 			     "Inconsistent encryption context (parent directory: %llu)",
 			     d_inode(dentry_parent)->i_ino);
-		err = -EPERM;
-	}
 	dput(dentry_parent);
 	return err;
 }
@@ -83,6 +82,8 @@ EXPORT_SYMBOL_GPL(fscrypt_file_open);
 int __fscrypt_prepare_link(struct inode *inode, struct inode *dir,
 			   struct dentry *dentry)
 {
+	int err;
+
 	if (fscrypt_is_nokey_name(dentry))
 		return -ENOKEY;
 	/*
@@ -90,10 +91,10 @@ int __fscrypt_prepare_link(struct inode *inode, struct inode *dir,
 	 * available, as it's implied by the dentry not being a no-key name.
 	 */
 
-	if (!fscrypt_has_permitted_context(dir, inode))
+	err = fscrypt_check_permitted_context(dir, inode);
+	if (err == -EPERM)
 		return -EXDEV;
-
-	return 0;
+	return err;
 }
 EXPORT_SYMBOL_GPL(__fscrypt_prepare_link);
 
@@ -101,6 +102,8 @@ int __fscrypt_prepare_rename(struct inode *old_dir, struct dentry *old_dentry,
 			     struct inode *new_dir, struct dentry *new_dentry,
 			     unsigned int flags)
 {
+	int err;
+
 	if (fscrypt_is_nokey_name(old_dentry) ||
 	    fscrypt_is_nokey_name(new_dentry))
 		return -ENOKEY;
@@ -110,16 +113,19 @@ int __fscrypt_prepare_rename(struct inode *old_dir, struct dentry *old_dentry,
 	 */
 
 	if (old_dir != new_dir) {
-		if (IS_ENCRYPTED(new_dir) &&
-		    !fscrypt_has_permitted_context(new_dir,
-						   d_inode(old_dentry)))
-			return -EXDEV;
-
-		if ((flags & RENAME_EXCHANGE) &&
-		    IS_ENCRYPTED(old_dir) &&
-		    !fscrypt_has_permitted_context(old_dir,
-						   d_inode(new_dentry)))
-			return -EXDEV;
+		if (IS_ENCRYPTED(new_dir)) {
+			err = fscrypt_check_permitted_context(new_dir,
+							      d_inode(old_dentry));
+			if (err)
+				return err == -EPERM ? -EXDEV : err;
+		}
+
+		if ((flags & RENAME_EXCHANGE) && IS_ENCRYPTED(old_dir)) {
+			err = fscrypt_check_permitted_context(old_dir,
+							      d_inode(new_dentry));
+			if (err)
+				return err == -EPERM ? -EXDEV : err;
+		}
 	}
 	return 0;
 }
diff --git a/fs/crypto/policy.c b/fs/crypto/policy.c
index 6dd510f93e6d..6ed01862302f 100644
--- a/fs/crypto/policy.c
+++ b/fs/crypto/policy.c
@@ -642,8 +642,8 @@ int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg)
 EXPORT_SYMBOL_GPL(fscrypt_ioctl_get_nonce);
 
 /**
- * fscrypt_has_permitted_context() - is a file's encryption policy permitted
- *				     within its directory?
+ * fscrypt_check_permitted_context() - check whether a file's encryption policy
+ *				       is permitted in its directory
  *
  * @parent: inode for parent directory
  * @child: inode for file being looked up, opened, or linked into @parent
@@ -658,9 +658,9 @@ EXPORT_SYMBOL_GPL(fscrypt_ioctl_get_nonce);
  * malicious offline violations of this constraint, while the link and rename
  * checks are needed to prevent online violations of this constraint.
  *
- * Return: 1 if permitted, 0 if forbidden.
+ * Return: 0 if permitted, -EPERM if forbidden, or another -errno code on error.
  */
-int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
+int fscrypt_check_permitted_context(struct inode *parent, struct inode *child)
 {
 	union fscrypt_policy parent_policy, child_policy;
 	int err, err1, err2;
@@ -668,15 +668,15 @@ int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
 	/* No restrictions on file types which are never encrypted */
 	if (!S_ISREG(child->i_mode) && !S_ISDIR(child->i_mode) &&
 	    !S_ISLNK(child->i_mode))
-		return 1;
+		return 0;
 
 	/* No restrictions if the parent directory is unencrypted */
 	if (!IS_ENCRYPTED(parent))
-		return 1;
+		return 0;
 
 	/* Encrypted directories must not contain unencrypted files */
 	if (!IS_ENCRYPTED(child))
-		return 0;
+		return -EPERM;
 
 	/*
 	 * Both parent and child are encrypted, so verify they use the same
@@ -690,33 +690,42 @@ int fscrypt_has_permitted_context(struct inode *parent, struct inode *child)
 	 * such access is even possible), given that any attempted access
 	 * already causes a fscrypt_context retrieval and keyring search.
 	 *
-	 * In any case, if an unexpected error occurs, fall back to "forbidden".
+	 * If an error occurs (e.g. -ENOMEM), return it rather than -EPERM so
+	 * that a transient failure is not reported as an encryption policy
+	 * violation.  Access is denied either way.
 	 */
 
 	err = fscrypt_get_encryption_info(parent, true);
 	if (err)
-		return 0;
+		return err;
 	err = fscrypt_get_encryption_info(child, true);
 	if (err)
-		return 0;
+		return err;
 
 	err1 = fscrypt_get_policy(parent, &parent_policy);
+	if (err1 && err1 != -EINVAL)
+		return err1;
 	err2 = fscrypt_get_policy(child, &child_policy);
+	if (err2 && err2 != -EINVAL)
+		return err2;
 
 	/*
-	 * Allow the case where the parent and child both have an unrecognized
-	 * encryption policy, so that files with an unrecognized encryption
-	 * policy can be deleted.
+	 * Now each of err1 and err2 is either 0 or -EINVAL, which means an
+	 * unrecognized encryption policy.  Allow the case where the parent and
+	 * child both have an unrecognized encryption policy, so that files with
+	 * an unrecognized encryption policy can be deleted, but forbid the case
+	 * where only one of them does.
 	 */
 	if (err1 == -EINVAL && err2 == -EINVAL)
-		return 1;
-
-	if (err1 || err2)
 		return 0;
+	if (err1 || err2)
+		return -EPERM;
 
-	return fscrypt_policies_equal(&parent_policy, &child_policy);
+	if (!fscrypt_policies_equal(&parent_policy, &child_policy))
+		return -EPERM;
+	return 0;
 }
-EXPORT_SYMBOL(fscrypt_has_permitted_context);
+EXPORT_SYMBOL_GPL(fscrypt_check_permitted_context);
 
 /*
  * Return the encryption policy that new files in the directory will inherit, or
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 354fc2d22df1..3fb3a67dd3b6 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1792,13 +1792,17 @@ static struct dentry *ext4_lookup(struct inode *dir, struct dentry *dentry, unsi
 			return ERR_PTR(-EFSCORRUPTED);
 		}
 		if (!IS_ERR(inode) && IS_ENCRYPTED(dir) &&
-		    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-		    !fscrypt_has_permitted_context(dir, inode)) {
-			ext4_warning(inode->i_sb,
-				     "Inconsistent encryption contexts: %llu/%llu",
-				     dir->i_ino, inode->i_ino);
-			iput(inode);
-			return ERR_PTR(-EPERM);
+		    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+			int err = fscrypt_check_permitted_context(dir, inode);
+
+			if (err) {
+				if (err == -EPERM)
+					ext4_warning(inode->i_sb,
+						     "Inconsistent encryption contexts: %llu/%llu",
+						     dir->i_ino, inode->i_ino);
+				iput(inode);
+				return ERR_PTR(err);
+			}
 		}
 	}
 
diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index ce5d536d892b..745db4b17ade 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -538,12 +538,15 @@ static struct dentry *f2fs_lookup(struct inode *dir, struct dentry *dentry,
 	}
 
 	if (IS_ENCRYPTED(dir) &&
-	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-	    !fscrypt_has_permitted_context(dir, inode)) {
-		f2fs_warn(F2FS_I_SB(inode), "Inconsistent encryption contexts: %llu/%llu",
-			  dir->i_ino, inode->i_ino);
-		err = -EPERM;
-		goto out_iput;
+	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+		err = fscrypt_check_permitted_context(dir, inode);
+		if (err) {
+			if (err == -EPERM)
+				f2fs_warn(F2FS_I_SB(inode),
+					  "Inconsistent encryption contexts: %llu/%llu",
+					  dir->i_ino, inode->i_ino);
+			goto out_iput;
+		}
 	}
 out_splice:
 	if (IS_ENABLED(CONFIG_UNICODE) && !inode && IS_CASEFOLDED(dir)) {
diff --git a/fs/ubifs/dir.c b/fs/ubifs/dir.c
index c67954f6bee0..b9026fef1e44 100644
--- a/fs/ubifs/dir.c
+++ b/fs/ubifs/dir.c
@@ -279,12 +279,15 @@ static struct dentry *ubifs_lookup(struct inode *dir, struct dentry *dentry,
 	}
 
 	if (IS_ENCRYPTED(dir) &&
-	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
-	    !fscrypt_has_permitted_context(dir, inode)) {
-		ubifs_warn(c, "Inconsistent encryption contexts: %llu/%llu",
-			   dir->i_ino, inode->i_ino);
-		iput(inode);
-		inode = ERR_PTR(-EPERM);
+	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode))) {
+		err = fscrypt_check_permitted_context(dir, inode);
+		if (err) {
+			if (err == -EPERM)
+				ubifs_warn(c, "Inconsistent encryption contexts: %llu/%llu",
+					   dir->i_ino, inode->i_ino);
+			iput(inode);
+			inode = ERR_PTR(err);
+		}
 	}
 
 done:
diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
index 28f2108e29f3..57898af1956f 100644
--- a/include/linux/fscrypt.h
+++ b/include/linux/fscrypt.h
@@ -384,7 +384,7 @@ int fscrypt_ioctl_set_policy(struct file *filp, const void __user *arg);
 int fscrypt_ioctl_get_policy(struct file *filp, void __user *arg);
 int fscrypt_ioctl_get_policy_ex(struct file *filp, void __user *arg);
 int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg);
-int fscrypt_has_permitted_context(struct inode *parent, struct inode *child);
+int fscrypt_check_permitted_context(struct inode *parent, struct inode *child);
 int fscrypt_context_for_new_inode(void *ctx, struct inode *inode);
 int fscrypt_set_context(struct inode *inode, void *fs_data);
 
@@ -577,10 +577,10 @@ static inline int fscrypt_ioctl_get_nonce(struct file *filp, void __user *arg)
 	return -EOPNOTSUPP;
 }
 
-static inline int fscrypt_has_permitted_context(struct inode *parent,
-						struct inode *child)
+static inline int fscrypt_check_permitted_context(struct inode *parent,
+						  struct inode *child)
 {
-	return 0;
+	return -EOPNOTSUPP;
 }
 
 static inline int fscrypt_set_context(struct inode *inode, void *fs_data)
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
