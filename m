Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092AC606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bASBakrI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XNIcLPo4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fM5ML0AI;
	dkim=neutral header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=bPNOoA+G;
	dkim=neutral header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mmC56Hts
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=wGPrXOInGAazn9UV8tvHV2n8OCcpjqutOvqkZVkzwoQ=; b=bASBakrIoXkc2tXxj2BrdDVwwM
	SoHplHbyJCzeIoqz7pD57HJgq5h3kyTrgsch4Z/MVqxMj16NGeffeW6gsT1lzH6FwoN/DD6DgGK5q
	tVTsYTObx8dZwfaLr4uX+E7JUoO+RCKttis1CY7LRohQ+WYtnqm3EE1outN3f9IkJwdQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZA0E-000000007Ei-24Nb;
	Thu, 03 Dec 2026 16:49:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <kyuwon.cho@skku.edu>) id 1xZA0D-000000007Ea-0pAn
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:49:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lsx/R74H70RSkcjTiR7iFM8b1LS0gJyLnRwIN1FVsn8=; b=XNIcLPo4WVfuO1ljU/gWfkFvkB
 mC0n0GU4r46qpiwTggNo3CJ+LUmlEsZ8cZYGmPDFxVJUyEmbSn3KGCAV49PSyipfrmUAUKtSL37gn
 vK0o+xZlLItd8ypbod9OCmnCX+Ii42O++aYcBz0OETgn/p1UqFMN3v9yc0jY71i/Y+fw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lsx/R74H70RSkcjTiR7iFM8b1LS0gJyLnRwIN1FVsn8=; b=fM5ML0AIA4DW2UF4FOSsqfhJuJ
 4imINJdKtNfXh+uueVJKWJbdl9uyO1O7bGM6BbN4J0Y4QXj9qwcSF9gOzBhzSSdVl3W+VaJ9B+N+z
 9/HGWkcoAyGOmB8L9wZci8kHORSYS8sLBptT5EBcXUM5uLDnKGYo40W7GH7/cgyEBFgY=;
Received: from cvsmtppost101.wmail.worksmobile.com ([125.209.209.39])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZA0B-000000004Jb-0XiB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:49:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
 s=s20171120; t=1796316579;
 bh=wWNQLjBpqJfXsGh8qAjYXkk3Q6CpRGeq/OcM8onUd2k=;
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=bPNOoA+GA420/32hRB4mAaLD1Z0vVAB3NQs79L6VpZqEXgJigtJreyWlS40i5RuGH
 fwAZnq09whsHuaY1LUiz2z2XrotXaSU2/sszOrJbU29PhAvheC83/AEwziHuOwXXuY
 70oVtA6/dxFUGnn8Dx3xIdes7oAeQ50S6r5QObk4px2N6Buz7oS+F2SANZqYtBrbpD
 uJ/7s9eyBkgv8QHaM0LFBlTdZPV7kWbJirgdjaeOEyRSq/Cqb4fIAw2VErM7DbkUvF
 W9ns7aUhve/cjAxIm8K4Rs2ZiKiJqa//l2mPexWZLPk+eaY0DmvH16rn0n5fpWOCUo
 Vpg6tbaJDOzhw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
 by cvsmtppost101.wmail.worksmobile.com with ESMTP id 2eLvXaGFRU2Bz90dpSCybA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 16:49:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks; 
 t=1796316579; bh=wWNQLjBpqJfXsGh8qAjYXkk3Q6CpRGeq/OcM8onUd2k=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=mmC56HtsiMN2vzqg+Ep0q/Cl3PjSLnKAeVUoQ3zgTrAaoV+wIU0Mm5nVV6EKaTc/a
 zUKHVvns66S0+D6c7z6mzp1lnfPvmoDc8gWV55PsGKtbtWikQ+2CwhWymjzk/lCyap
 OC+UxKRvR9AwPoBoExZzQ0mWnfQZyDjiVHfvf+WtY8fQXsAMPksV7p+jnSN+j4Mvsv
 p9SUw4E9F/A7O9w45X1AaCyD84ajc/gEK9q8vFm8dBYRyNNaYlI+6hfnZrmQMB4AAx
 wJtCsvXFssTaohz85DuZU1z0ejGw2DwKUM4yaq9LTljV+Qir8fbFW37WnD0/ZVAJtd
 1SG9+P2Hcr11g==
X-Session-ID: znlieCD7RSasXy299An5-A
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdK/KoMlFqJZ+Hm/Fqud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
 by cvnsmtp101.wmail.worksmobile.com with ESMTP id znlieCD7RSasXy299An5-A
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 16:49:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  4 Dec 2026 01:49:38 +0900
Message-ID: <179621422451.2666571.12437649974941883500@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZA0B-000000004Jb-0XiB
Subject: [f2fs-dev] [PATCH] f2fs: reject a user area smaller than one segment
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Chao Yu <yuchao0@huawei.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Checkpoint validation accepts any nonzero user_block_count. The debugfs
status code converts this count to whole segments and uses the result as a
divisor, so a crafted checkpoint with fewer than one segment causes a
divide by zero.

Require the user area to contain at least one complete segment before the
checkpoint is accepted.

Fixes: 9dc956b2c852 ("f2fs: fix to do sanity check with user_block_count")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a crafted F2FS image whose checkpoint declares a
nonzero user area smaller than one segment, then reads the filesystem's
debugfs status file. Mounting the image and accessing debugfs require root
in the initial namespace.

The decoded trace is:

  Oops: divide error
  stat_show (fs/f2fs/debug.c:243 fs/f2fs/debug.c:457)
  seq_read_iter (fs/seq_file.c:231)
  seq_read (fs/seq_file.c:163)
  full_proxy_read (fs/debugfs/file.c:379)
  vfs_read (fs/read_write.c:552)

With this patch, the reproducer completes without a divide error on
fe6ff8d5d675. The patch also builds on the current F2FS tree at
b61a029304bb.

 fs/f2fs/super.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 2f9ef2abfba8..86916ac45b1b 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4353,7 +4353,8 @@ int f2fs_sanity_check_ckpt(struct f2fs_sb_info *sbi)
 	segment_count_main = le32_to_cpu(raw_super->segment_count_main) +
 			(f2fs_sb_has_readonly(sbi) ? 1 : 0);
 	log_blocks_per_seg = le32_to_cpu(raw_super->log_blocks_per_seg);
-	if (!user_block_count || user_block_count >=
+	if (user_block_count < BIT_ULL(log_blocks_per_seg) ||
+	    user_block_count >=
 			segment_count_main << log_blocks_per_seg) {
 		f2fs_err(sbi, "Wrong user_block_count: %u",
 			 user_block_count);


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
