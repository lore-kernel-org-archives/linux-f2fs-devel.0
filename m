Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BE5606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LgIgpUzc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j9uA9eLv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WB8KrarR;
	dkim=neutral header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aVEr2pbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=nvDvLraKM3b7S72moXKRo7ETIjSQRqtMOnGs1mjUm+E=; b=LgIgpUzcVmSiDCdafYGN6yJgp5
	OBE6XIMCG7kghfgVj/jvhgDHVSIC9pns1wnAJLThYcXf1d0AIetWkLt47p4VexWOOcl34pGcq3oRI
	k2Nhc1IW0vN29mWOF7gThxqL3nJlpOTIIZJ0AMRA2jESf1+i4/i6MdyrIZaLpVe01GP4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgnNH-000000006fZ-2cZo;
	Thu, 24 Dec 2026 18:17:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <foresthhys@163.com>) id 1xgnNG-000000006fT-06jf
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:17:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RdsLPNWdTK1z28iwgoNFg/ee2dnXj2afnlfFDffk/MM=; b=j9uA9eLv5zqHCsPIunsauYdb9D
 lGHwbh4hQNzMzxdvAUAfSZ1py69VTs/M9z6VCKRLT3A54a6XFUlhBVmeni7Ay2TzdaKD+m8BlsZoK
 K4wTBBRY3k1MmgMn1Up4j9uuqAmCMY2jmeuWLyg/uwA3UpQMglMQRtyTr+g9J97PfAT4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RdsLPNWdTK1z28iwgoNFg/ee2dnXj2afnlfFDffk/MM=; b=WB8KrarR7Tk2Fd96pZukgE4405
 T8e9Sp3ujAAkdAvlU170mjNfdqhrwDGc4h8Y9MJBB774q3VRFk6H4Bd8M7vXPW+Paeux/f7m3qT56
 IicXoM0Vshmd9EKtguTos2ABSl2f/9PEzu4woeHf286x/maZjpm+UWkmfB63ziWvG9wI=;
Received: from m16.mail.163.com ([220.197.31.4])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgnN6-000000000GQ-19QW
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:17:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Rd
 sLPNWdTK1z28iwgoNFg/ee2dnXj2afnlfFDffk/MM=; b=aVEr2pbMViz/F9DoAr
 CLwYLi/YL9Yh2jcEQp2kZPWg4fY5+3vtn4ekNyKhq9FpVdVYpPDLrRzD3zR9hniG
 tHpsh+0rqCQ7os0pvZtNhbwWAYEAMGmAeNSJKbvMMbOdgMoaibqFniLSntxF7gBD
 LA0/NR8B5TZba5wcYEqHzf3o8=
Received: from user-ThinkStation-P920.. (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wBXRjiMYS1rj6xMRQ--.59617S2; 
 Fri, 25 Dec 2026 02:16:45 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri, 25 Dec 2026 02:16:43 +0800
Message-ID: <20261224181644.3216820-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wBXRjiMYS1rj6xMRQ--.59617S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3Ww4kCw1DGw1rJryfXrb_yoWrJr1fpa
 yYk34UKr4UtrWfXws2vF4kAFyY9a4kWay5GF95Cw18Aw10gr1qqF1xKF1aqF47Krs5Ja4j
 qF42vay8uayUXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnsjbUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0A2hqGstYY2jWgAA3H
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgnN6-000000000GQ-19QW
Subject: [f2fs-dev] [PATCH] f2fs: validate parent link count before removing
 directories
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Directory link counts include the parent and the '.' entry.  A live
directory must therefore have an i_nlink greater than two before
removing a child directory, overwriting an existing directory, or moving
one out.  __do_unlink() currently validates the child inode but not its
parent, while rename and cross rename update parent link counts without
checking that a decrement is valid.

If a corrupted or otherwise inconsistent inode arrives with i_nlink
equal to two, two such operations can reduce a connected parent from
two links to zero.  The inode can then be treated as unlinked and
deleted during eviction, including the root inode.  A further decrement
can underflow the unsigned link count.

Reject these operations when a directory parent cannot sustain the
decrement, and mark the filesystem as needing fsck.  Check before
changing directory entries or link counts so that the operation leaves
the on-disk namespace untouched.  A valid parent directory has at least
three links before losing a child directory, so this does not affect
valid filesystems.

Fixes: 6b4ea0160ae2 ("f2fs: add core directory operations")
Fixes: 57397d86c62d ("f2fs: add inode operations for special inodes")
Fixes: 32f9bc25cbda ("f2fs: support ->rename2()")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing and validation:
- git apply --check: PASS.
- checkpatch --strict: 0 errors, 0 warnings, 0 checks.
- Incremental kernel build: PASS.
- Unmodified kernel: With the persisted parent link count set to 2,
  removing children drove a live connected directory to i_nlink 0 and
  triggered drop_nlink() WARNING.
- Patched kernel: rmdir returned EUCLEAN and F2FS reported the invalid
  parent i_nlink before decrementing it.
- Patched kernel: both same-parent directory replacement and cross-parent
  directory rename returned EUCLEAN without changing the namespace.

Reproducer and logs:
https://gist.github.com/ForestHYS/7e7297fe5eb0fd485512a85348420bcb

The patch was prepared with assistance from AI.

 fs/f2fs/namei.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index ce5d536d892b..2668589d59c6 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -593,6 +593,12 @@
 	if (!de)
 		return IS_ERR(dentry_block) ? PTR_ERR(dentry_block) : 0;
 
+	if (S_ISDIR(inode->i_mode) && unlikely(dir->i_nlink <= 2)) {
+		f2fs_warn(sbi, "%s: directory inode (ino=%llx) has invalid parent i_nlink",
+			  __func__, dir->i_ino);
+		goto corrupted;
+	}
+
 	if (unlikely(inode->i_nlink == 0)) {
 		f2fs_warn(sbi, "%s: inode (ino=%llx) has zero i_nlink",
 			  __func__, inode->i_ino);
@@ -1050,6 +1056,13 @@
 		}
 	}
 
+	if (old_is_dir && (old_dir != new_dir || new_inode) &&
+	    unlikely(old_dir->i_nlink <= 2)) {
+		err = -EFSCORRUPTED;
+		set_sbi_flag(sbi, SBI_NEED_FSCK);
+		goto out_dir;
+	}
+
 	if (new_inode) {
 		if (IS_DEVICE_ALIASING(new_inode)) {
 			err = -EPERM;
@@ -1258,6 +1271,12 @@
 				old_dir_entry != new_dir_entry) {
 		old_nlink = old_dir_entry ? -1 : 1;
 		new_nlink = -old_nlink;
+		if ((old_nlink < 0 && unlikely(old_dir->i_nlink <= 2)) ||
+		    (new_nlink < 0 && unlikely(new_dir->i_nlink <= 2))) {
+			err = -EFSCORRUPTED;
+			set_sbi_flag(sbi, SBI_NEED_FSCK);
+			goto out_new_dir;
+		}
 		err = -EMLINK;
 		if ((old_nlink > 0 && old_dir->i_nlink >= F2FS_LINK_MAX) ||
 			(new_nlink > 0 && new_dir->i_nlink >= F2FS_LINK_MAX))



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
