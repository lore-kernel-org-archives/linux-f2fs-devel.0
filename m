Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C869606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KFt0IrlF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OoYH7V64;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l243LFoM;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYteFtZ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JbqsFLArVTxyYOLQNV0Ubfd6OWIhL8ki9RqoZm2A4k0=; b=KFt0IrlFDZt+sN
	xULmwbgo/RNTnCZcxYDdIWUrglQLRWIWtLcHGRpak0k0inZCUCnf1aFJJiX/b5NWeB5jBkQUmP916
	52ChKMbkTeZ9CWgPT3pitYc3kp7Evswuc4fVBf5n/repwUUXg5leCBuQQwMlgtOQFq7nCmcthujcX
	sqI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYFRK-000000005WL-3eIO;
	Tue, 01 Dec 2026 04:26:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xYFRJ-000000005W7-0nl1
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 04:26:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8mnUgbB2vk3eOlnO121LHo5YqcNHMOJ7fVsSvGYLYKU=; b=OoYH7V643BMeOrw9v/9Zra6Fm6
 SPmeL/eU1y6o2vEVABMIrru/2A2HCoPWK7E4UZDWTMnIj7tY0zRFgE27nQpaf+pRQ/Hx/VQZCaBbP
 XfkuZiLcxSt9+jNrV55GfrR2K9qegHtb5qTq8EZW/pQI1APtPr1lUVHEIJ5aVgpdLvFk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8mnUgbB2vk3eOlnO121LHo5YqcNHMOJ7fVsSvGYLYKU=; b=l243LFoMwIB0BJ7WHbyiHR1r1k
 R10EW02vBpKfB4wGQ2JPUl4hAYLTiMfvdxU04Cief9k36qiEsBkSk4hCcnxJ4Mq2hWt5/4S9UmScg
 D7H9erIsh3Bdz0dmV4Pp2tLDE+KAra40YToU2kMzNDlmm6Ny+Vef/Nrp8RCNei8VFoLo=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYFRI-000000003Mr-1sVj
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 04:26:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A891462188;
 Tue,  1 Dec 2026 04:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CD11F0093B;
 Tue,  1 Dec 2026 04:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796099154;
 bh=8mnUgbB2vk3eOlnO121LHo5YqcNHMOJ7fVsSvGYLYKU=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ZYteFtZ6E0W745u2/gboACFSRilQV/WDa3aOQWahZlaLPXtGDPkOCntHlQXYLRJaS
 OYGfHtEl/9ZxC8ThvWIhHfL2ocBjHvMKtcVMrbqdORew66c8ltkjggjXtw7dS5rEL9
 Qc9rqExkPmg4gk1IFtfTVfm6HBU3PRFFQiGUEfBfMUheEcZzI3YvIqD8ybAkSYZ8Pc
 MP3/gbuqJYMniNkQlGxEc4ZGyGa+WgUENIsZALtxifiBk64PvXF+LK9vHXEZX33FCz
 5ADS8d9y5kbdaJ9iiAmgL75FBbFcvk3G9v1UX7m2F3I2vDV5TdUYU+lW/a6jEAA+J4
 vPdTpXRqSBChw==
Message-ID: <3baba04b-5db7-4b97-8284-f6fcef69baa2@kernel.org>
Date: Tue, 1 Dec 2026 12:25:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Wentao Liang <vulab@iscas.ac.cn>, jaegeuk@kernel.org
References: <20261104030757.1537720-1-vulab@iscas.ac.cn>
 <233616a7-798e-4229-97e4-0919cc61fc40@kernel.org>
Content-Language: en-US
In-Reply-To: <233616a7-798e-4229-97e4-0919cc61fc40@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYFRI-000000003Mr-1sVj
Subject: Re: [f2fs-dev] [PATCH] f2fs: log the inline-data inode before
 dropping its reference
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
Cc: "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jaegeuk,

I think we should merge the patch from Wentao as the first one sent the patch.

Rather than below two:

https://lore.kernel.org/linux-f2fs-devel/20261118-f2fs-gc-v1-1-297612253f6c@gmail.com
https://lore.kernel.org/linux-f2fs-devel/20261125103502.30568-2-fourier.thomas@gmail.com

On 11/11/26 16:24, Chao Yu wrote:
> +Cc f2fs mailing list
> 
> On 11/4/26 11:07, Wentao Liang wrote:
>> gc_data_segment() calls iput() and then formats inode->i_ino into the
>> error message.  If that was the last reference, the inode has been
>> evicted and the inode number is read from freed memory.
>>
>> Move the message ahead of iput() so it is emitted while the inode is
>> still pinned.
>>
>> Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
>> Cc: stable@vger.kernel.org
>> Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
>> Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> Reviewed-by: Chao Yu <chao@kernel.org>
> 
> Thanks,



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
