Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC37606A682
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EPyQvQCz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OjhiLn35;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X7GJjcmb;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdkE5B6u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bdg9xLGvLFge8LlqgMJ1RGESXgxk/Q75IUnkJJ5hclg=; b=EPyQvQCzWxMwStppgDsl8FqySz
	UxZc3UxRvYL3OaE7PJdZdYHEK0hvJvpxV2skyuUUotEG6LsZc3shxc3Tze76LwY18/JrmVMmBvcWv
	YwJh/Z+LPub1nywUPSdsdDB9ams0FKwI6WzAD+S/flCBhPHvVatKN76W447e5E+6rbyk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8b-000000005Sw-3TTk;
	Mon, 28 Dec 2026 14:55:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC8L-000000005OO-0JMD
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9PopkKPjUWpd9hWU72TEvI96rwqyd80AxcwB/4YImdU=; b=OjhiLn35+Eoi4g8aw9qDoPxsNu
 GJ0quAAHIHQ+cha6F6CU5uq/U7j7TI4NuOnawNe9DKOJzMTW9zgcHgOrsSc4aimii8f4o2E0q5CDB
 d41FFDFZOtjgJvgcYP8xY0JPPMMOKenrZpIjA8pBOBlGXBhjEICvAoWyPIEdzq3YAr4E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9PopkKPjUWpd9hWU72TEvI96rwqyd80AxcwB/4YImdU=; b=X7GJjcmbyT66w8AvSPBg0AR5ha
 uvKLiSIc1KTlz+KMFc/JFSJ08a7cAm3Kqldb3RrjnL8jGFPC8FFG50XpEEdJF5PBehn+nNrwHKFP1
 sQ9Qezo1v/bu/JoM3r7oogJcIY0gC7sXIenx9LBjqmg8dh1gK8zwd8Z/gKPNi1GmCZL8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC8G-000000003ke-16cj
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B02B961332
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DB71F000E7;
 Mon, 28 Dec 2026 14:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469722;
 bh=9PopkKPjUWpd9hWU72TEvI96rwqyd80AxcwB/4YImdU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=RdkE5B6uQGd+1iq0tHz7k/r0zvloU7wGFwNi32is2ceBL8GUnMnjUpjQuOCwuF71C
 eO4JqDMm+d6n3OkdvBwKYsisOqmaMpask0EGbrUzHrNgGHu8C+8bdpfub2Q5q68LVq
 /Rv6tK37VCzomedwIq5MJuTIkJctGJ8eCNQpN4tB9JPNtWRCTVWmpvgbscFQtDsCu/
 40XRwQucn9ZBoFRSldGpYeDOFbK/PZeU7rBeWmriNk1QJqVS9pKhcbO05VxDTlJsJJ
 /OTiXGGoKrEiTIp9MUzl0ksjJFWMHgOXba21pbeQU4cTkQkd7oOqx1enwzYnyvv6fJ
 oOLT/rjH46HWg==
Date: Mon, 28 Dec 2026 22:54:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-16-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1958; i=asj@kernel.org;
 h=from:subject:message-id; bh=1hS69vqdorL7z/nkcGaOlY9yejWTbDgeofmbrqjww0s=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKix5bsqWr/+mxqx0UnWjopWay0r7HZ9/OkVIR7pPy
 NyRvHlVRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZjItKMM/8u4N1/LWuKp+mPG
 keyF++8Wv7po/dTN869GreXM6m9iGkoM/32Of6zqfKZdqeT4S6mP8eWf/pywY4d9ji6d3i5cOzH
 7IScA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiC8G-000000003ke-16cj
Subject: [f2fs-dev] [PATCH v4 16/19] fstests: generic/744: use new helper
 _require_clone_mount()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org, zlang@kernel.org,
 linux-btrfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace _require_duplicate_fsid() with the newly introduced
_require_clone_mount() helper to verify kernel support for mounting
cloned block devices with duplicate UUIDs.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc         | 14 --------------
 tests/generic/744 |  8 ++++----
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/common/rc b/common/rc
index 1b69312ad969..1c243e322228 100644
--- a/common/rc
+++ b/common/rc
@@ -6304,20 +6304,6 @@ _random_file() {
 	echo "$basedir/$(ls -U $basedir | shuf -n 1)"
 }
 
-_require_duplicate_fsid()
-{
-	case "$FSTYP" in
-	"btrfs")
-		_require_fs_sysfs_feature_attr temp_fsid
-		;;
-	"ext4")
-		;;
-	*)
-		_notrun "$FSTYP does not support duplicate fsid"
-		;;
-	esac
-}
-
 # Can we find a program in the $PATH?
 _have_program() {
 	command -v "$1" &>/dev/null
diff --git a/tests/generic/744 b/tests/generic/744
index cda10e0f66ba..330d86ce826a 100755
--- a/tests/generic/744
+++ b/tests/generic/744
@@ -25,8 +25,7 @@ _cleanup()
 . ./common/filter
 . ./common/reflink
 
-# Modify as appropriate.
-_require_duplicate_fsid
+_require_clone_mount
 _require_test
 _require_block_device $TEST_DEV
 _require_test_reflink
@@ -66,11 +65,12 @@ loop_dev2=$(_create_loop_device "$loop_file2")
 clone_filesystem ${loop_dev1} ${loop_dev2}
 
 # Mounting original device
-_mount $loop_dev1 $mnt1
+_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev1 $mnt1
 $XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo | _filter_xfs_io
 
 # Mounting cloned device
-_mount $loop_dev2 $mnt2 || _fail "mount of cloned device failed"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev2 $mnt2 \
+					|| _fail "mount of cloned device failed"
 
 # cp reflink across two different filesystems must fail
 _cp_reflink $mnt1/foo $mnt2/bar 2>&1 | _filter_test_dir

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
