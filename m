Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0D3606A32C
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MDwpDM86;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aySygVtq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gAkUygIn;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWeH9vv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XoGxTPzZ+iiJKx4POaUSKjGclN/02DUxLcrIVLfP+G0=; b=MDwpDM86GJ6VoNsjBT9QYoJLS2
	6amt8QdDD5RbFrcSXdws+zbaQ6/4frRKMDW4+qihRLYQnupcBE+0TwIbiTHugtN0pr8ZPIOxTl2+v
	7zrY+52SBkByBL8ULtkwf7v2Af11Sa72+7BGTo/IOBGbOkEWFZeKBuA+QRlbEbjx1rwM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcnKu-000000003x3-3g45;
	Sun, 13 Dec 2026 17:26:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashal@kernel.org>) id 1xcnKu-000000003wx-1Jo6
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:26:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Vw31SddWVrrTqfgi1Ymqdx2Bt4BYzq6fX/XnC1hdYw=; b=aySygVtqrqIA1/78Y/Iea7Ias/
 kvv8BAfSFAZ3EpyjFg6UxcKVt0Br+tXGQgi9gR8Vrn40zj6sHo9jKFCAE3GlTj07gqfgyGmRMb6Ed
 K94zeMBDl04djVJSbq8SNwEmOKWSIySayf1zLR7cngbcmgE9UnaMiS16vuR3uy3ujDJs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Vw31SddWVrrTqfgi1Ymqdx2Bt4BYzq6fX/XnC1hdYw=; b=gAkUygInkt1U3+NsfYEd6vFEca
 BOoObtYPpYcC3I3WT00BhI9JHtqOHXgD/zyrU1W7joq87BDhtjoddsrPx1zWQRn0ThEGvigO1e/UT
 N/wRJubUQFLDYxvHE2eb8c1m+zSGhdLHhBP/DWjoKGQF5Bpb+BXnsvDYRxDiXqFwM31o=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcnKt-000000007MG-3xsa
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:26:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86ADF436EA;
 Sun, 13 Dec 2026 17:26:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6871F01563;
 Sun, 13 Dec 2026 17:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797182766;
 bh=6Vw31SddWVrrTqfgi1Ymqdx2Bt4BYzq6fX/XnC1hdYw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=bWeH9vv/+HXoIXPW/64jweBfgbMHIsi2vd8IJxpPt20ATpYgEEcK81wagY9Wif2G6
 r6k2d55kQpcxPZoBr/jK68ZZMnrm9xILU2qd1s3PfhXbU/Ilkl/6yIc1F2zTmM/T+W
 yYCNuU5tgPhWG2JLfiDDUd/GpLoJeCPFQSSj49e7WpmQUQ9CCVhmNfUebwuWrIJ4Da
 +GLqs9S5weKf059YzTnunb5EFnoW+kU74+axuM2BIolbSWfIjK37fYb62vgMgCjUus
 it9m+NQpv8JD5plt8ZuEQaHIBYIpK65o4YNRFAEO0JLDoMxADEnuGBomi8FnC3o0Yb
 qPrzdCYmvDX8A==
To: Salvatore Bonaccorso <carnil@debian.org>,
 Vivek Goutam <vivekgoutam2003@gmail.com>, 1155086@bugs.debian.org,
 Yangtao Li <frank.li@vivo.com>, Chao Yu <chao@kernel.org>,
 Jaegeuk Kim <jaegeuk@kernel.org>
Date: Sun, 13 Dec 2026 12:25:44 -0500
Message-ID: <2026-12-13-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
References: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcnKt-000000007MG-3xsa
Subject: Re: [f2fs-dev] [regression 6.1.y] Linux kernel Oops in
 f2fs_issue_flush() when booting kernel 6.1.191 and later
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Sasha Levin via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Sasha Levin <sashal@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, regressions@lists.linux.dev,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 "Barry K. Nathan" <barryn@pobox.com>, Julian Lorentz <zsiamion@hotmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> 6.1.190 works for me, but 6.1.191-rc2, 6.1.194, and 6.1.195-rc2 all
> oops when booting.

6.1.191 got 967eaad1fed5 ("f2fs: fix to set flush_merge opt and show
noflush_merge") and 458c15dfbce6 ("f2fs: don't reset unchangable mount option
in f2fs_remount()") without b3d83066cbeb ("f2fs: fix to avoid NULL pointer
dereference in f2fs_issue_flush()"), which fixes this ro to rw remount case.
Every newer tree has it. I've queued it for 6.1 rather than reverting the two.

-- 
Thanks,
Sasha


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
