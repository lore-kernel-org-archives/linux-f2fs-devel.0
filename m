Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2D9606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iA43kNSp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BVuoWECE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SwiflyFB;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDNmyZcX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-Id:MIME-Version:Date:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PCAX5rwodGbnJoWFNuFPD6yoLFMM15yJueNF4ayGBUk=; b=iA43kNSpJqOLuHJcbz1N5hBkEy
	k8ifkddOL6/Ri+kEnaa19m/uZtpWUfKOaqaPJ22TTPTHF5I8OIKqo89qRXhdDrq7qEqeQzzKD9wX3
	7NGrIf8pKvnbeELrD3g/GDQxU6pblcO541shaHw//6nW4B14SH7REVSvGxsrNYgmhHOE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbshL-000000008Qd-0Ncb;
	Fri, 11 Dec 2026 04:57:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <devnull+dickson.wu.certik.com@kernel.org>)
 id 1xbshK-000000008QW-2zQY
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 04:57:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Reply-To:Cc:To:Message-Id:Content-Transfer-Encoding
 :Content-Type:MIME-Version:Subject:Date:From:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E3qCJKb1LISkKm/g/MZjvEiK5HUM9MqhEkn4caPjAgs=; b=BVuoWECEJY1jys1ULsQjhSmxao
 iBmhY641+3pMGxbBh0Zyrvn6xbRrQXUGyNuLf8NHpooHbaQ2yA237PfsYTs/0GzjS7B/mdLMMiGLN
 FiHt3Aka/a6hOJEHVa2uCJI8is+zRc0Nqv36QvHft4oljDQQTazyw3dARNLknMfdgRz4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Reply-To:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E3qCJKb1LISkKm/g/MZjvEiK5HUM9MqhEkn4caPjAgs=; b=SwiflyFB0a1+8fT0IVhmJ5pGvG
 AtDLiCp7zxdE8WgGfEepZoF9kYSkzEztgjD6iIFnPLGm8SIZqdNFUEPPeCMehYkovYS41Girajk35
 tj8GZ8KDoebn7lEDkvMFSh6qxzhPqPE1aWlHOzBP1+S2pjesrKomdzEBKSQR8tmGdW1k=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbshJ-000000000YG-3s26
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 04:57:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41871600BF;
 Fri, 11 Dec 2026 04:57:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796965048;
 b=1Wpw/c4aUDbeZEDeOPujpvU51r5gGNB9Jl7pZHFvuOLvddoUt3YCfrlxF9jRxjqqJlXV
 fG5v970wWmIPPie+3lkE9KXjopWNiC+ra/3jxXYYXkWA7eS7i5Bp4uS5BFaeT1ZLvIXx+
 bB4DO2gx4nMnCvX9SKkqmF4I9YfXf0iYLg4oRVqvhNzAUJQpK9R+kjoUYYrKLkCCU+yac
 cy/yL9FD5hqYE1RapxhugJHRHGQD7F62Rx4anl7Ak0CSbZRWUrSz65F3Yc6VuDNtOLNqy
 rmCB9pvjt4zNwi+2bQ6vBA5MWSnn1F3ks5w8lAwsWDkYkJHLXNZGNs/HRAdIYiULINQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796965048;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=E3qCJKb1LISkKm/g/MZjvEiK5HUM9MqhEkn4caPjAgs=;
 b=Dqoez7K/Jd+aFw3p/gBiI53oYkCNUkXuZPTRRPQjhs3kncp+YjgY2RaU5IwIBrun5OdT
 ocs44kHLH6qxZ1O91U/mDXl6mmBS+ayrjTkVXDu14ad9CntGf+IZOt46bAdPGbkGf9+/9
 0ZcQ1ZWR00AkgIddpWdtAMKutM/g+TRzarDOydrU93u5NTw7P1WIO0FOkRvS3ihhR4uoi
 tKMABVZF+SKRdx8eic/Uica9LY3dtbkFwligtdwNpPY50U/46h7BcB8/iQNxaBgEfevdX
 8+dcQ1ARAhXfy2IUTszWA7rDyqPdsUf6LRRy6qBu+LK1zOPnfGc2mEfw++Tj1tvqQig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 774AD1F0093B;
 Fri, 11 Dec 2026 04:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796965047;
 bh=E3qCJKb1LISkKm/g/MZjvEiK5HUM9MqhEkn4caPjAgs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=DDNmyZcXgaQ/gqc6wLVsxgfC/v6TJY2nUXRNWHaepTNhrAtxAEvZqOXd0Vdd8HOFp
 anvOxEIBxdZziKVJ5xmku/Zrcf1AQlAM7d8ux0yWlgHlp7Z7r8RQjtMANHSd0nq8zn
 v/4InsjctneC/v+vfF8R2iD37Z5mdGkbs+Jme5ISlMsKvLQcPY2zfItcZIboB8QrCf
 6CGZBxi0pcpwYUGJrojqe84ukp/y8w3OvpL2tDGHSnQbKhZggNzx5U2Jv50UOV0BR6
 EqcAnH2Oxf0LxN7OOsC+BwhWkr9Pzg/YbnOEjCU0rYwm780Q3RrzdCbpfPWvXlLVos
 RAQe3vrysvcUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 07E0D524D8;
 Fri, 11 Dec 2026 04:57:27 +0000 (UTC)
Date: Fri, 11 Dec 2026 04:53:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-f2fs-61-v1-1-116ebd509feb@certik.com>
X-B4-Tracking: v=1; b=H4sIAL6BG2sC/y2MQQrCMBAAv1L27FY3QhS/Ij0k242NSCLZKkrp3
 03U4wzDLKBSoiicugWKPKPGnCrQpgOeXLoIxrEymJ2xZIgwmKBoCVmOEvbhwGQFan0vEuLrezq
 D7al/w/DT+vBX4bldWuidCvriEk9NqaRxzvmGzW//d1jXD276LO+aAAAA
X-Change-ID: 20261211-f2fs-61-ce8ef3f7c16e
To: stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964798; l=3631;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=BvfIJ8ba1kS4DyBotL5IoSvxaNXwongyiZec5d5CWvk=;
 b=dJvFMnadfOrxR+kYxoMUFReXaD4dADbIow/p/vKeqgbfUf0b3gZmQ6I6ZyL1JNtfiFqdGC0EX
 nuB2xXpaGXGC1AZLX7WZn69UHym6a1U/EMaOL1F3HtmxI/+fHaUrw3z
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbshJ-000000000YG-3s26
Subject: [f2fs-dev] [PATCH 6.1.y] f2fs: fix incorrect FI_NO_EXTENT handling
 in __destroy_extent_node()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Dickson Wu via B4 Relay via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: dickson.wu@certik.com
Cc: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Jaegeuk Kim <jaegeuk@kernel.org>, Yongpeng Yang <yangyongpeng@xiaomi.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yongpeng Yang <yangyongpeng@xiaomi.com>

commit 1f70ddb28a3c71df124da5fa4040c808116d6bb9 upstream.

When __destroy_extent_node() sets the inode flag FI_NO_EXTENT, it does
not reset the length of the largest extent to 0 and update the inode
folio. Since modifications to the extent tree are disallowed afterward,
the cached largest extent may become stale. This can trigger the
following error in xfstests generic/388:

F2FS-fs (dm-0): sanity_check_extent_cache: inode (ino=1761) extent info [220057, 57, 6] is incorrect, run fsck to fix

In the f2fs_drop_inode path, __destroy_extent_node() does not need to
guarantee that et->node_cnt is 0, because concurrency with writeback
is expected in this path, and writeback may update the extent cache.

This patch reverts commit ed78aeebef05 ("f2fs: fix node_cnt race between
extent node destroy and writeback"), and remove the unnecessary zero
check of et->node_cnt.

Fixes: ed78aeebef05 ("f2fs: fix node_cnt race between extent node destroy and writeback")
Cc: stable@vger.kernel.org
Reported-by: Chao Yu <chao@kernel.org>
Suggested-by: Chao Yu <chao@kernel.org>
Signed-off-by: Yongpeng Yang <yangyongpeng@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>
Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick. 6.1.y has no EX_BLOCK_AGE extent tree, so one hunk
has slightly different context; the changed lines match upstream.
6.6.y, 6.12.y and 6.18.y already have this fix.

Tested on v6.1.194:
- x86_64 W=1 build of fs/f2fs/extent_cache.o, base vs patched, no
  warnings; bzImage builds for both
- boot-tested base and patched kernels under QEMU/KVM with f2fs
  built in. No f2fs image was mounted, so the extent cache paths were
  not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 fs/f2fs/extent_cache.c | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index b4c14efc83cd..c55d7d3305fc 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -76,10 +76,9 @@ static bool __may_extent_tree(struct inode *inode, enum extent_type type)
 	if (!__init_may_extent_tree(inode, type))
 		return false;
 
-	if (is_inode_flag_set(inode, FI_NO_EXTENT))
-		return false;
-
 	if (type == EX_READ) {
+		if (is_inode_flag_set(inode, FI_NO_EXTENT))
+			return false;
 		if (is_inode_flag_set(inode, FI_COMPRESSED_FILE) &&
 				 !f2fs_sb_has_readonly(F2FS_I_SB(inode)))
 			return false;
@@ -624,14 +623,10 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 
 	while (atomic_read(&et->node_cnt)) {
 		write_lock(&et->lock);
-		if (!is_inode_flag_set(inode, FI_NO_EXTENT))
-			set_inode_flag(inode, FI_NO_EXTENT);
 		node_cnt += __free_extent_tree(sbi, et, nr_shrink);
 		write_unlock(&et->lock);
 	}
 
-	f2fs_bug_on(sbi, atomic_read(&et->node_cnt));
-
 	return node_cnt;
 }
 
@@ -657,12 +652,12 @@ static void __update_extent_tree_range(struct inode *inode,
 						tei->blk, 0);
 	write_lock(&et->lock);
 
-	if (is_inode_flag_set(inode, FI_NO_EXTENT)) {
-		write_unlock(&et->lock);
-		return;
-	}
-
 	if (type == EX_READ) {
+		if (is_inode_flag_set(inode, FI_NO_EXTENT)) {
+			write_unlock(&et->lock);
+			return;
+		}
+
 		prev = et->largest;
 		dei.len = 0;
 

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-f2fs-61-ce8ef3f7c16e

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>




_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
