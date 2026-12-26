Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5A7606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XKwnlXBv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RWoM7fjC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ic9/Yf3D;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ4KW6MF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=AHQRLcnTnWUclSZqi+I798A99LLPimvAwhN9abSq/B8=; b=XKwnlXBvR9FMtUF+P2GGPq9bkz
	bkSPn9BmR9Q3FPb8VpFiMdsiG+5ar7YP23UcBTlNmIP3jE33m/MGZT2YsPLrSt8lm/VnUHH36hC6X
	zciK2jU9tzjvNUc/ksjSRFtwU66GNCu8vqTzrM8XUB0WhvXwkhffJybMG4CGKC9LbMlc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhS7y-000000002yx-22WF;
	Sat, 26 Dec 2026 13:48:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <nzzhao.sigma@gmail.com>) id 1xhS7k-000000002y0-3wTg
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:47:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Content-Type
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=; b=RWoM7fjCGMQZJ1JT4KRCBv8fOL
 QFJyf87AnJouIQSRhlX5LFiiRSIhr1/tye4+isQjtOOVkq8lm385M2W9Ke9z5O1N0sR++O9oSlcqI
 0aDzJg0/AkQCorPOQ+Gyq0YogT89FUbD9Q5K7j38F/KKuoqmULHRuYNbWv6btXYZ0yEg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Content-Type:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=; b=Ic9/Yf3DPxxjlZLMdAIfLCT5jO
 13Kt/kv0g7cGLoY73UmLBk/aWNxBDtdkPwYMG/Uxd5vvhW8xz//xJtow5Kr6kDrQyHUnzZ4qKEz9Z
 RtE9AOmE2e7h4Juupx4hHhzlojvwidRWrj/762JjomutCecDETWF4DYIgDx6cs9I1veI=;
Received: from mail-pj2-f7.google.com ([74.125.227.135])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhS7k-00000000071-2Xec
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:47:52 +0000
Received: by mail-pj2-f7.google.com with SMTP id
 98e67ed59e1d1-3bb70a29d57so3264895a91.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 05:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798292867; x=1798897667; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
 b=gZ4KW6MFq6oGA9PqxzvNM2tt03IQnTBgzR3/bE8bgp0VZbq1whwmYT2sMqyJmy1dc9
 r7UAwwmn+L/Yeh5Va2FHEplvMaeMimqe6jbdZ35a+FykCktJ8/Ix2z0/IW0sB4wvtvI9
 W3MIiJEknDVs2RXzcmLqyr93qvBVTO7xQx6L8EXGysDq8bOIpDKR7aUgCHKrsBg/vRk0
 IvbQBw44e3IhpXwgW2Dz3vGwni901EVHbSFAj7J6nGamShPdCjCZGvLm6hOPICWtfOMz
 5LC6UDgI65RsxZhPrw/R/0BiA5fjyH7Ur5h561hX0wpiPxiRM/z8ULH/Q8XzOCIYqSTj
 cJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292867; x=1798897667;
 h=content-transfer-encoding:mime-version:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
 b=kTsGyM4RTIb4eqvUy5B0xLdknLqko85/1nijb3c/3o8WLHvUNtaSI3jBuxfnlDw7Kg
 ysUv9nFgMke8gI4Wa7FFYOrO9rzs+5OVVS/+H3gCSpjPqipt22U4BNFkpwfPxMc+/fAd
 D+EB8I0zSFGR8ebAlgmo3DpjNF3VPDh5HN6hE7Ak0NU6gd40miTnZHnYCnMK5C1ciXnF
 u8HxwKsbAd0A0bQKHty/kax3/sOsqVDQmmj/ji6wfnhrKJdXxNi8ocyxWQ02aSXUEE2e
 1D+RolO1DtDo0c/SQYMCkIKRclsp+fwUr6uRqD3Tu5dPMnd+Fm8SYFiTrYwvMRJ60pHW
 6Q7A==
X-Forwarded-Encrypted: i=1;
 AL+hErE2zaczrMkk8JXBrmazElsG0fCqVjuS6+f0BhKjK0vgIFIIKnbI9mVMNK/ERGws69WQ2+m8gdJYtBcKd8vOfwZE@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEKAry6lRjrXCfXGx/J3b60ZbiqehY23kInYAKuYruZCYT3Dx1M
 YKtO3vN0BQ+LY2TTFQB0hBvZWAL8IGoFzXZXU0QU1ml3UGWuoeXIOMVf
X-Gm-Gg: AZFdTZeUBU6u2Ic2fEcGya8zFTS7uPiHAHpD7GnH22en9rhQutBgEU+Je+ER91q33ma
 ZojrFvcVxTrhLU4lJHm+U7dR/9BBFTwWoNJ/2GHAOHqjqfoKDjXA+hu3IN5o8FlVnk2hVp+VfQ9
 hS3Na5drRbA8GTrXJ7kRRkD9PC6oQ+tyiyWThvGIqS9fYUBI3DyRgXkNSdtErGIILO/q+as0ZT6
 yx+459DnsHwdkCHKMdMKmqFMl/zmOIwqRQTwC+5VnQwwlvTCur66bpCeUKtCULXmkKJTAnTEv3h
 c1Erc+o3GU8ZPzPNM7h9Nw+tU08sq9H2e0g8e1bY1aMl5n8vfZwabb4k8J1/pmxBLQqVWidW16o
 1m0d35pdQYy5MUf4VoGcKNvZYx/MnYenV3TE7Ned+8nbo9jTrlzWPJP5/q0Vws34yPtfNqSSAFz
 /8xK21spAyZvxmsoHZ0G0prAkHK1zm6C2kYB/PjmOMrxIzu4zxscQNSY8E4midoFfwzjQ48FHQu
 KN1QwSiqjd0c2N7a2Rp4NlRmzJzsFoIGxwEcvnXvXAgP3tcRqkbwPnsy83HsrySUwRXAdr79zMP
 rKPocaF8f1Q+yb4DUlPiaEjg2frLNqE+gYygtnmQH281cFOE5yX2SwT3BRYIch/n+9+ALBy40k1
 TvHDMORf4ruH1
X-Received: by 2002:a17:90b:4c10:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3bbbb9d8657mr11439520a91.67.1798292866815; 
 Sat, 26 Dec 2026 05:47:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm23349168a91.2.2026.12.26.05.47.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:47:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Date: Sat, 26 Dec 2026 21:47:42 +0800
Message-ID: <179829279027.3470626.2167195048731958519@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
 <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhS7k-00000000071-2Xec
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED
 checks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiahao,

I note you put patch v2 in the same thread as v1.  Could you please start
a new thread when you send the next version?  It helps patchwork/b4 and
reviewers track each revision separately.

Thanks,
Nanzhe


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
