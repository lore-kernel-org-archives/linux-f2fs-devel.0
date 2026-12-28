Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8332606A684
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iJdXYIIv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PouGqzX6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QPo7UaB5;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEzWhbzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:In-Reply-To:References:Message-Id:
	MIME-Version:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UFh9qKi5geWvaxYlfPLRVhjrxBPcrzk/AfHQnZaCkGM=; b=iJdXYIIvXMEURScw2tsxYJf8eQ
	jQmToYUZvwWhVoEGPDoZ0johmk70xeNPB+g9NTZUrJwn3IoO67mV1wAFTM6G6cWMN5JU2uRuhkyuM
	9DCetlZn7TJSDUQMK8bat7rVJTkG2kzoIEgettrHHY3I5r2mzAzbODLXkF9w3WNL3THo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xiC8W-000000007fX-1cRT;
	Mon, 28 Dec 2026 14:55:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xiC8L-000000007eJ-0JVb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=; b=PouGqzX6e9zYqaGcifJl5dA3rd
 Pfg46+675DhuvN6PcUbyZPD/WyzWGUSo0BqF0cJ7faPsNGX18ia08i8Xq5Wieheg6+GlPCkvORljQ
 Yo+AzHZcgRZP07i5XhhFBFnhDBhH4yCs3LtTdo39CT+8oT3zfhcqPuAKHoXLSSVMQ/do=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=; b=QPo7UaB5G56hI0u6H/cFiFajjQ
 ExW0cmm3AtPc/rX1zNvJVgFuBMNwDMhlOmO2EOgtZehLbQDn7a2EqWPORxlj3+yhHtYQW9VRC9F31
 JR4VsmaaW7fOeSJkwDS87Nhc4wKc6cVB+sF10THD8oi1Z1F3ZUFLJHnkpPudLbSgiJqw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiC8I-000000003iX-0RvO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 14:55:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A8EA6132F
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E005E1F00936;
 Mon, 28 Dec 2026 14:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798469724;
 bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=cEzWhbzsvr7uLezXK+KGMHT6pcohE0RkpjbsSPiMWeGYrzH1nI7fGzSsmJCB5Lfzd
 6aoQ7ZRZ4zt4qIYe4FBGvmpDhj8yWCN+cq0r2QvI2qfPtvporH+rv2z49M3zOl0Wgb
 zGlXrIBH5CgEi7NIqAWugaSQZcfUUg6PLcL+aTgv5rvFrjnrKoLkTN80OJTgBi9aDa
 58ftD+O9gKR5yaAlZZXlHgzFyc58t6DpTL2SDKu2GbcvAsZ66mZ1iuLj6eBAxl89Bp
 0MjOWamH1m3cq0vHppnL0HAwYgpLN1mrVyYmY/Ih7bV5UIyCopzarYTU+AV+WcnfiG
 4sB/+hCbdwRGA==
Date: Mon, 28 Dec 2026 22:54:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-f_fsid-v4-17-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3212; i=asj@kernel.org;
 h=from:subject:message-id; bh=qFGLZU9CXWMzMBbTsBQDCAMaTBvWPxrPlpmlhjIG0f0=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqy+rDQveisZcLf+0x+L/xmL93M+FvpnVvOYx/csR
 /1Vb9a0jlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRR2mMDOvSbMv+niyLtVU/
 Ole9ZFv6zRlb1ZKXJAVqS7WuTkxym8Hwv0Dr98xrz5cv2yL8xb+FLcVqjVhAnqCZ71ZzlpnHTl8
 8yg4A
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiC8I-000000003iX-0RvO
Subject: [f2fs-dev] [PATCH v4 17/19] fstests: generic/744: migrate to
 _create_cloned_loop_devs()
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

Switch generic/744 to use the common _create_cloned_loop_devs() helper
to format, modify, and clone the underlying loop devices, avoiding
open-coded clone setup and teardown logic.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/744 | 70 +++++++++++++++++++++----------------------------------
 1 file changed, 27 insertions(+), 43 deletions(-)

diff --git a/tests/generic/744 b/tests/generic/744
index 330d86ce826a..c522d6f46713 100755
--- a/tests/generic/744
+++ b/tests/generic/744
@@ -10,71 +10,55 @@
 . ./common/preamble
 _begin_fstest auto clone volume tempfsid
 
-_cleanup()
-{
-	cd /
-	rm -r -f $tmp.*
-
-	_unmount $mnt2 &> /dev/null
-	_unmount $mnt1 &> /dev/null
-	[ -b "$loop_dev2" ] && _destroy_loop_device $loop_dev2
-	[ -b "$loop_dev1" ] && _destroy_loop_device $loop_dev1
-	[ -n "$seq" ] && rm -rf $TEST_DIR/$seq
-}
-
 . ./common/filter
 . ./common/reflink
 
-_require_clone_mount
 _require_test
 _require_block_device $TEST_DEV
 _require_test_reflink
 _require_cp_reflink
 _require_loop
 
-clone_filesystem()
+_cleanup()
 {
-	local dev1=$1
-	local dev2=$2
-
-	_mkfs_dev $dev1
-
-	_mount $dev1 $mnt1
-	$XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo >> $seqres.full
-	_unmount $mnt1
+	cd /
+	rm -r -f $tmp.*
 
-	# device dump of $dev1 to $dev2
-	dd if=$dev1 of=$dev2 conv=fsync status=none || _fail "dd failed: $?"
+	_unmount $mnt2 &> /dev/null
+	_unmount $mnt1 &> /dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
 }
 
-[ -n "$seq" ] && rm -rf $TEST_DIR/$seq
-mkdir $TEST_DIR/$seq
+add_foo()
+{
+	local orig_dev="$1"
+	local temp_mnt="$TEST_DIR/$seq/temp_mnt"
+
+	mkdir -p $temp_mnt
+	_mount $(_common_dev_mount_options) $(_clone_mount_options) $orig_dev $temp_mnt
+	$XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $temp_mnt/foo >> $seqres.full
+	$XFS_IO_PROG -c 'fsync' $temp_mnt/foo
+	_unmount $temp_mnt
+}
 
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Setup base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs add_foo
 mnt1=$TEST_DIR/$seq/mnt1
 mnt2=$TEST_DIR/$seq/mnt2
-mkdir -p $mnt1 $mnt2
-
-loop_file1="$TEST_DIR/$seq/image1"
-truncate -s 300m "$loop_file1"
-loop_dev1=$(_create_loop_device "$loop_file1")
-
-loop_file2="$TEST_DIR/$seq/image2"
-truncate -s 300m "$loop_file2"
-loop_dev2=$(_create_loop_device "$loop_file2")
-
-clone_filesystem ${loop_dev1} ${loop_dev2}
+mkdir -p $mnt1
+mkdir -p $mnt2
 
 # Mounting original device
-_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev1 $mnt1
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1
 $XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo | _filter_xfs_io
-
 # Mounting cloned device
-_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev2 $mnt2 \
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 \
 					|| _fail "mount of cloned device failed"
 
 # cp reflink across two different filesystems must fail
 _cp_reflink $mnt1/foo $mnt2/bar 2>&1 | _filter_test_dir
 
-# success, all done
-status=0
-exit
+_exit 0

-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
