Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8804E606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OjAu140z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JFrvXkrs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bi4evHWv;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efcW57vW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Mime-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hYo+4CeR9DRkzHD4Fc10nJITJ/bGoTRI7o1n6avaQtM=; b=OjAu140zKkie53K3NhgothwXlE
	mA9C63BtsGXasnfz/6lOxiaBWZraOzQvhmIx6lf9cOXgfYWTFauTWNx6CiYzI31B/sw1kMrL/qdbF
	qL2IZ+hWe/0/gnE59kUthFAR7CwU+zbbL8DgeifbViMIStOiQkEpwPGcc7tzTEWZZiHo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaHfS-000000004ZU-2RAi;
	Sun, 06 Dec 2026 19:13:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1) (envelope-from
 <3rpkVawcKAJc9IF75IJ7FF7C5.3FD@flex--irogers.bounces.google.com>)
 id 1xaHfR-000000004ZF-14Om
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:13:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:From:Subject:Message-ID:
 Mime-Version:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=; b=JFrvXkrsUL1XUcLaC3CY9q3yDV
 se/tJRZLKPYZEPqrPlWOn+X1jSltpcTak3XulSy9KfNPzA3V+A6PqhYRqo9iXmNZNGbyLkO4L1lUn
 yyWrf4A8UA0bEmcNRmdCyEtjNAmxXkTlzTUnDFOYG57KUwTm8jjOJteTbvE9sMwgyCR0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Sender:
 Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=; b=bi4evHWvWcaOiXW5k5Wz2ISjc2
 C5Cl/9GS/m7u2ho8oYBpMZNIGg5PjgVd4Uf+gSbH3h2wKquYWSaPMH7vAP6ItYMMh9zPzSu6UeZ8Y
 BkMFyCJy5C1dGLC9HlyFh/AHPEV9DpEPMAXIyEtvLTwF6C42mL7FWwnhRNy/qgcoo29Q=;
Received: from mail-vk1-f199.google.com ([209.85.221.199])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaHfQ-000000004yN-09lm
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:13:01 +0000
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5f0245a9009so1597640e0c.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796584374; x=1797189174;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=;
 b=efcW57vWL/URkQZJUQ9vLB8if+EhxAYTI7vM5lmuZ2bqDcsjrxqBwnpn48emerddlN
 EqT1eNbVSqwcRzTpz1bM1GeVRDtmNBnPvYCeXZgkZjBIhGZgazKM8e2Uha7a/UUuCDby
 A9ijFVxzfclb6cYDyGiWx4tkTr4JacnKb/3BCdba8w8UJXrediDMQALkQW/1LAkknAW8
 Nse8mH4IYwBgdwh9n4pQtbRcBKU9s6wWu6U51xeM0wNINNYSMK0a6ARgGHtZTLc6Nal4
 yyDa2yGDS3xSDofeG4Ggm3bda/W7QTrLL3Pg+tdv70OWlg6Ifh5EEqZtlAjJ2PdAstQ2
 /3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796584374; x=1797189174;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zl/VVf9AUSYLt0OMKcgzCVPyGut4FWw2lUiaqK0dbV8=;
 b=jQiBssZr0os+tMTRa97amG5+RmF3DRmAvNxXHhsMDrOohJ+kmPaCB/wPbM9kytvrF5
 nAeUYkwkf59s9YZrAKcQzfTEIECZ3xtve7Tp/pTDKrM/ZSIPS1eqAbPMP88HvyF9Oe03
 XDqo2uf+BGhISnomFA9cFhh8qjHsWc3yjIJ0W/QUgQDkSaCl0QSJjDavH6cIcT3o0jA+
 I9ZDAG8n56wQ63DBin0Acz1TAl54GGB9oWTEoz75bNQJEf5xk5sf4ZXBNpNUZQypnWr5
 TLhFchW8wj79nl4PVadkOrgUF6A/4Fm/omr7PornBtiEfqTRkKAN29OgYl7+lJzYo+Y8
 ewAw==
X-Forwarded-Encrypted: i=1;
 AL+hErEgcQ5nYbeAYrfqPgicgAGS+Yw2pAVOz9b4mQ/38zYPX1mqS6vE+ejwKqrrIIL4ZwTOQPf+2p0wM6vW3QlzABMO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHUtluQPfQHRVVsoJFj46v2eIp1e0SobsxrgVNk8Bm9vG6IBijp
 bEYMvmsOkmr4m+/kwP3MQefxoY9BudQQ6advvWea0ihcAvuCXA2HeREdlWXV24AVM+1njGd7YNI
 Fmc+8QQJUoQ==
X-Received: from dybqf19.prod.google.com
 ([2002:a05:7301:6493:b0:386:b61f:b88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:705:b0:386:c6e4:5732
 with SMTP id 5a478bee46e88-38751fbfe04mr8593531eec.3.1796577710791; Sun, 06
 Dec 2026 09:21:50 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:40 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172140.3909597-1-irogers@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
X-Spam-Score: -7.6 (-------)
X-Headers-End: 1xaHfQ-000000004yN-09lm
Subject: [f2fs-dev] [PATCH] f2fs: sysfs: Dynamically allocate f2fs_kset,
 f2fs_feat, and f2fs_tune
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Ian Rogers via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Ian Rogers <irogers@google.com>
Cc: Ian Rogers <irogers@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_kset, f2fs_feat, and f2fs_tune are static kset/kobject instances
in tristate module f2fs whose kobj_types lacked .release callbacks.
When unloading f2fs (or unwinding a failed f2fs_init_sysfs()) with
CONFIG_DEBUG_KOBJECT_RELEASE=y, kobject_delayed_cleanup() can run after
the module has been unmapped. In addition, the error paths in
f2fs_init_sysfs() skipped kobject_put() on the kobject whose
kobject_init_and_add() failed.

Even with module-resident release callbacks waiting on completions,
free_module() only calls synchronize_rcu() and does not wait for a
preempted kworker to finish returning from module text. Allocate
f2fs_kset via kset_create_and_add() and f2fs_feat/f2fs_tune via
kobject_create_and_add() with kobj_attribute-based sysfs groups so all
three use the built-in release callbacks in lib/kobject.c, and remove
f2fs_feat and f2fs_tune synchronously via kobject_del() before putting
them so no module show/store callbacks can execute after exit.

Fixes: bf9e697ecd42 ("f2fs: expose features to sysfs entry")
Fixes: a907f3a68ee2 ("f2fs: add a sysfs entry to reclaim POSIX_FADV_NOREUSE pages")
Fixes: b635f2ecdb5a ("f2fs: fix uninitialized kobject put in f2fs_init_sysfs()")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 fs/f2fs/sysfs.c | 163 +++++++++++++++---------------------------------
 1 file changed, 50 insertions(+), 113 deletions(-)

diff --git a/fs/f2fs/sysfs.c b/fs/f2fs/sysfs.c
index 770ceb12e178..7215585d69fb 100644
--- a/fs/f2fs/sysfs.c
+++ b/fs/f2fs/sysfs.c
@@ -64,12 +64,6 @@ struct f2fs_attr {
 	int id;
 };
 
-struct f2fs_base_attr {
-	struct attribute attr;
-	ssize_t (*show)(struct f2fs_base_attr *a, char *buf);
-	ssize_t (*store)(struct f2fs_base_attr *a, const char *buf, size_t len);
-};
-
 static ssize_t f2fs_sbi_show(struct f2fs_attr *a,
 			     struct f2fs_sb_info *sbi, char *buf);
 
@@ -1061,25 +1055,6 @@ static void f2fs_sb_release(struct kobject *kobj)
 	complete(&sbi->s_kobj_unregister);
 }
 
-static ssize_t f2fs_base_attr_show(struct kobject *kobj,
-				struct attribute *attr, char *buf)
-{
-	struct f2fs_base_attr *a = container_of(attr,
-				struct f2fs_base_attr, attr);
-
-	return a->show ? a->show(a, buf) : 0;
-}
-
-static ssize_t f2fs_base_attr_store(struct kobject *kobj,
-				struct attribute *attr,
-				const char *buf, size_t len)
-{
-	struct f2fs_base_attr *a = container_of(attr,
-				struct f2fs_base_attr, attr);
-
-	return a->store ? a->store(a, buf, len) : 0;
-}
-
 /*
  * Note that there are three feature list entries:
  * 1) /sys/fs/f2fs/features
@@ -1098,18 +1073,18 @@ static ssize_t f2fs_base_attr_store(struct kobject *kobj,
  *     please add new on-disk feature in this list only.
  *     - ref. F2FS_SB_FEATURE_RO_ATTR()
  */
-static ssize_t f2fs_feature_show(struct f2fs_base_attr *a, char *buf)
+static ssize_t f2fs_feature_show(struct kobject *kobj,
+				 struct kobj_attribute *a, char *buf)
 {
 	return sysfs_emit(buf, "supported\n");
 }
 
 #define F2FS_FEATURE_RO_ATTR(_name)				\
-static struct f2fs_base_attr f2fs_base_attr_##_name = {		\
-	.attr = {.name = __stringify(_name), .mode = 0444 },	\
-	.show	= f2fs_feature_show,				\
-}
+static struct kobj_attribute f2fs_base_attr_##_name =		\
+	__ATTR(_name, 0444, f2fs_feature_show, NULL)
 
-static ssize_t f2fs_tune_show(struct f2fs_base_attr *a, char *buf)
+static ssize_t f2fs_tune_show(struct kobject *kobj,
+			      struct kobj_attribute *a, char *buf)
 {
 	unsigned int res = 0;
 
@@ -1119,8 +1094,8 @@ static ssize_t f2fs_tune_show(struct f2fs_base_attr *a, char *buf)
 	return sysfs_emit(buf, "%u\n", res);
 }
 
-static ssize_t f2fs_tune_store(struct f2fs_base_attr *a,
-			const char *buf, size_t count)
+static ssize_t f2fs_tune_store(struct kobject *kobj, struct kobj_attribute *a,
+			       const char *buf, size_t count)
 {
 	unsigned long t;
 	int ret;
@@ -1136,11 +1111,8 @@ static ssize_t f2fs_tune_store(struct f2fs_base_attr *a,
 }
 
 #define F2FS_TUNE_RW_ATTR(_name)				\
-static struct f2fs_base_attr f2fs_base_attr_##_name = {		\
-	.attr = {.name = __stringify(_name), .mode = 0644 },	\
-	.show	= f2fs_tune_show,				\
-	.store	= f2fs_tune_store,				\
-}
+static struct kobj_attribute f2fs_base_attr_##_name =		\
+	__ATTR(_name, 0644, f2fs_tune_show, f2fs_tune_store)
 
 static ssize_t f2fs_sb_feature_show(struct f2fs_attr *a,
 		struct f2fs_sb_info *sbi, char *buf)
@@ -1681,62 +1653,9 @@ static const struct kobj_type f2fs_sb_ktype = {
 	.release	= f2fs_sb_release,
 };
 
-static const struct kobj_type f2fs_ktype = {
-	.sysfs_ops	= &f2fs_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_kset is
-	 * a static struct kset in tristate module f2fs, and f2fs_exit_sysfs()
-	 * calls kset_unregister(); unloading the module unmaps the static
-	 * storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kset f2fs_kset = {
-	.kobj	= {.ktype = &f2fs_ktype},
-};
-
-static const struct sysfs_ops f2fs_feat_attr_ops = {
-	.show	= f2fs_base_attr_show,
-	.store	= f2fs_base_attr_store,
-};
-
-static const struct kobj_type f2fs_feat_ktype = {
-	.default_groups = f2fs_feat_groups,
-	.sysfs_ops	= &f2fs_feat_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_feat is
-	 * a static struct kobject in tristate module f2fs, and
-	 * f2fs_exit_sysfs() calls kobject_put(); unloading the module unmaps
-	 * the static storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kobject f2fs_feat = {
-	.kset	= &f2fs_kset,
-};
-
-static const struct sysfs_ops f2fs_tune_attr_ops = {
-	.show	= f2fs_base_attr_show,
-	.store	= f2fs_base_attr_store,
-};
-
-static const struct kobj_type f2fs_tune_ktype = {
-	.default_groups = f2fs_tune_groups,
-	.sysfs_ops	= &f2fs_tune_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): f2fs_tune is
-	 * a static struct kobject in tristate module f2fs, and
-	 * f2fs_exit_sysfs() calls kobject_put(); unloading the module unmaps
-	 * the static storage without waiting for final kobject cleanup.
-	 */
-	.release	= NULL,
-};
-
-static struct kobject f2fs_tune = {
-	.kset	= &f2fs_kset,
-};
+static struct kset *f2fs_kset;
+static struct kobject *f2fs_feat;
+static struct kobject *f2fs_tune;
 
 static ssize_t f2fs_stat_attr_show(struct kobject *kobj,
 				struct attribute *attr, char *buf)
@@ -2047,22 +1966,30 @@ int __init f2fs_init_sysfs(void)
 {
 	int ret;
 
-	kobject_set_name(&f2fs_kset.kobj, "f2fs");
-	f2fs_kset.kobj.parent = fs_kobj;
-	ret = kset_register(&f2fs_kset);
-	if (ret)
-		return ret;
+	f2fs_kset = kset_create_and_add("f2fs", NULL, fs_kobj);
+	if (!f2fs_kset)
+		return -ENOMEM;
 
-	ret = kobject_init_and_add(&f2fs_feat, &f2fs_feat_ktype,
-				   NULL, "features");
-	if (ret)
+	f2fs_feat = kobject_create_and_add("features", &f2fs_kset->kobj);
+	if (!f2fs_feat) {
+		ret = -ENOMEM;
 		goto unregister_kset;
+	}
 
-	ret = kobject_init_and_add(&f2fs_tune, &f2fs_tune_ktype,
-				   NULL, "tuning");
+	ret = sysfs_create_groups(f2fs_feat, f2fs_feat_groups);
 	if (ret)
 		goto put_feat;
 
+	f2fs_tune = kobject_create_and_add("tuning", &f2fs_kset->kobj);
+	if (!f2fs_tune) {
+		ret = -ENOMEM;
+		goto put_feat;
+	}
+
+	ret = sysfs_create_groups(f2fs_tune, f2fs_tune_groups);
+	if (ret)
+		goto put_tune;
+
 	f2fs_proc_root = proc_mkdir("fs/f2fs", NULL);
 	if (!f2fs_proc_root) {
 		ret = -ENOMEM;
@@ -2072,19 +1999,29 @@ int __init f2fs_init_sysfs(void)
 	return 0;
 
 put_tune:
-	kobject_put(&f2fs_tune);
+	kobject_del(f2fs_tune);
+	kobject_put(f2fs_tune);
+	f2fs_tune = NULL;
 put_feat:
-	kobject_put(&f2fs_feat);
+	kobject_del(f2fs_feat);
+	kobject_put(f2fs_feat);
+	f2fs_feat = NULL;
 unregister_kset:
-	kset_unregister(&f2fs_kset);
+	kset_unregister(f2fs_kset);
+	f2fs_kset = NULL;
 	return ret;
 }
 
 void f2fs_exit_sysfs(void)
 {
-	kobject_put(&f2fs_tune);
-	kobject_put(&f2fs_feat);
-	kset_unregister(&f2fs_kset);
+	kobject_del(f2fs_tune);
+	kobject_put(f2fs_tune);
+	f2fs_tune = NULL;
+	kobject_del(f2fs_feat);
+	kobject_put(f2fs_feat);
+	f2fs_feat = NULL;
+	kset_unregister(f2fs_kset);
+	f2fs_kset = NULL;
 	remove_proc_entry("fs/f2fs", NULL);
 	f2fs_proc_root = NULL;
 }
@@ -2094,21 +2031,21 @@ int f2fs_register_sysfs(struct f2fs_sb_info *sbi)
 	struct super_block *sb = sbi->sb;
 	int err;
 
-	sbi->s_kobj.kset = &f2fs_kset;
+	sbi->s_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_kobj, &f2fs_sb_ktype, NULL,
 				"%s", sb->s_id);
 	if (err)
 		goto put_sb_kobj;
 
-	sbi->s_stat_kobj.kset = &f2fs_kset;
+	sbi->s_stat_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_stat_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_stat_kobj, &f2fs_stat_ktype,
 						&sbi->s_kobj, "stat");
 	if (err)
 		goto put_stat_kobj;
 
-	sbi->s_feature_list_kobj.kset = &f2fs_kset;
+	sbi->s_feature_list_kobj.kset = f2fs_kset;
 	init_completion(&sbi->s_feature_list_kobj_unregister);
 	err = kobject_init_and_add(&sbi->s_feature_list_kobj,
 					&f2fs_feature_list_ktype,

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
