Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F8F606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gQVNdBep;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SBqrh/1c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SZROsANG;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1WAjY27
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=v0hycycwrZPBKiezdTd5P3F24sz1YfglGMrwqQ7uJZE=; b=gQVNdBepA1rdQHLZo+6k5UTtqs
	yYgpg4QHJKUD0n1Bh/ilw847TzfAwpemcHelclQlxQCOSckA89c8A4W0ZpunyAjBrSOaB0ueWeVgM
	qbXyzTxK3/hGmwnD8vdKRyLlLKexf7KnAM4chTHthZp/EVnNh1br3uB3L9YRfFAsRxQM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZPYV-000000003Vx-1IAt;
	Fri, 04 Dec 2026 09:26:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZPYT-000000003Vr-3yhv
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 09:26:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=; b=SBqrh/1c5y/Lhn8b7CjDhEBC/R
 ByA6m+5WsurRWAfNnLPbdfDNAVOpcussDH2L+5UlbxSoqOssk1OBrjITZQVcApqbTz0LhTcd1JhY6
 lqxmeKObAdBQYspB6Fi/1hqEy596HctJR+4y0w5D+3jpvPGzQ224wfV0D81wiAJLSZ9w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=; b=SZROsANGbQK3oXI8ZYfxypMfkV
 e9mLbzpRU7ICv4XvqZHrq50thL7VQgM+5Y33npIAqzgZdfam4jy5O0FAH4cxKPH4WMXZLaOQ04UrE
 UUGT6SNSrEX7PyLdA5CmDiyjDZEgACz2X7Pb3cAoQaBRD38uiULgUJg85thMhaW6Adl4=;
Received: from mail-ot1-f67.google.com ([209.85.210.67])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZPYP-000000002bi-3CGV
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 09:26:13 +0000
Received: by mail-ot1-f67.google.com with SMTP id
 46e09a7af769-86156cf8a7eso1430350a34.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 01:26:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376364; cv=none;
 d=google.com; s=arc-20260327;
 b=T38t6A9y3kNzLsxxL8SMiMVeCFxXJhFEf2LLCdaRyMrh6lmMyon4DSgh8QB9sgRPTu
 j+/7OZVYjECfDKZJjhWp9PbvF/jxrsLbp+r2zY5kwwV6yCEPbLmohwaFwpdn3qaiGICM
 zJua1V8NL1GNEnRR2MG0xOszGmsdaTgOnOId6+hDdFJiQQCBvZmxlZQhHc06xkzVRVYJ
 VxexMQrM5gJqtX13EynHP5Bl4RlNRDCceAfMGV+t/mKhOAluYgmHF0HTnx9wDmeUUTuu
 WX67mUNtVJTOFlFjeJrDPonO9tl66rLKw/fDf62ZjCRC15iHMQDC/HHwW33XdmqEhegg
 vqMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
 fh=cgLLqtM9YSsZTaVvG20ofO8LwLB/ToyMgp83L6cyA70=;
 b=fNJJ2/XqcDEsdgHfhrPRwPRJ3TZF0WxcZ7ADmiqcMHjWNUTIi20IwcKQ7y8qBNL7+1
 cowof5BlNLACL5JJODImQZOM5OAxqdARdqZQdye9KAcA9gyGchndFninDhgs+2XT6IEj
 lRgu8dRbi6kUKENOgJzOjc0uMTxeORWTDMQqm/hfIZgyoVQTi/mPB14FMLMIhixpPF6U
 k4rk9CyYoo0Avlxo49y2v9ZGq7tQyaktc3E31c4K4GeOFhYC5rqLoUJm29965LIUH8Es
 tgeUkz+6iEDuH5iTSCn+r7fS1RSSC/GGk+OmjEpMecIMKBxfml8ih+pYdH+GSt7kwfAf
 uNjw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796376364; x=1796981164; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
 b=U1WAjY27XQcFxdA+awP0OPjsztMTASOXBImJGKlnYIG6aZakpF5dKgjp1OJ6KqPEwe
 /F+RVj2xW1pu8PXa/zJhnsFXSA66D1LacXWxTJETGkmwqSwZOUxwnv6CzI1W11Ap5UmJ
 UOXYfMK1bgKDRONXGan9x+k9S+eJuryrsY+j7f1B2YzvTJoRDpMB8bcL797MNq2s9J5i
 lq2McEv/PZ7UvQa/jwJNq4ftzDhapmeKebRnDLgXVubDylu3EQDEG9dymZzQs8mLViav
 rkeFwzWrB39peHXIf7CZ3x0PFZeHi54uUCcsDubYvQpaRYq+00mpNdlTvT5jtbY4wqF3
 y4/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796376364; x=1796981164;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
 b=tXdsOgEOIjI2jZk7xM9bF7+BBMj6DxVfBh4RsCVhotNmHdSo6UYL9nJVFLETSMw+sT
 uJhbofj3FgGHC6AqSwBXKW3fG7GZnaOnixNvEBWs83wcDhnJY9KbBPrM7InPut8YPSBy
 BHv3EI14YZvuCMr/MDEW3e41McoNeUqYs/HXJ6qZgfsNQtfreEzGnU08nzI3lNuDL8kd
 lnWdcNs1h6tZVgCvIc9OC7h04H8fpCUOYYiBt4Tza562cn1HlxKasxnbQ1pj15wRBIXn
 c6Jmoe1CVYDLk0u9ewCEGz/mXtTNAMOeOqot3SHpTGSIyZyGfb/gQRB64LSJ1KAokz/p
 kGzA==
X-Forwarded-Encrypted: i=1;
 AL+hErHjsXjHvyarfx6v2e5WCkMddPO/Pwjhe5wgWQ3f8JBt9VOvVenkKAaWubc+cGnBbY22Ju/QyuuPDmWgEkrbxW8z@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9c3AQh0zsBe4EqVR34VTMeRWtiPJYtzufM1XvtUqpLytXrl93g
 8zrFenmAR9PGyNvVF3l1EpG5kVfj9YpB7gp8mVB11WhENSqcffO+wnzjAcnYlE5ZwfvWQwlKKjb
 A654o0h0SJfxue0vz80sXPdYCWrwhSH8=
X-Gm-Gg: AZFdTZelNcBT093i7TKY9ekJwn0TVCwveEZP5PTzMPM8XBTSnw47WFV95pFkRja2xPX
 TzwxN8O3fTq6hgi6aRop8U/9VizzMi0NEwjBmVs8l5xe5GxkCL8sWfsNLcDHsDP38nXb/ecSdsj
 UIgZhVP8oSz2H2i8ToGF1I6QJJPTMIz1dDqBAj54nY25TWx4v9G5MjIWd8wQR1RTimlFZnbl55u
 O589h89dIK3I9MDFzurVP1NIB8UGpoKvaP0QkvjajMA2t8dz+BbG/XZ3y1FiVWMZqm8jVHH+Pgr
 /1AxmvQI6CSlnq0Gt26kGTQ2IdX0qM3lnOkb+eQCsmAQwcnRjz2qJbux/gVPHVZlL8Zv5wMgSg+
 KqD0seOvXHTmqnuCPh3lx3P8WPZ0W0hYIBVw3QhBYBoSDC/ArNtF4lkRYO3atfjVPm1ASrg8Q/2
 ZgnPxBgVrPpUSsq779tO5fB2Q3V2CRMRpygREvzm6h4HHmEIPFYS9l
X-Received: by 2002:a05:6820:8118:b0:71b:22a7:b096 with SMTP id
 006d021491bc7-71bdf683e24mr3622234eaf.24.1796376363812; Fri, 04 Dec 2026
 01:26:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112214303.16198-1-dennylin0707@gmail.com>
 <CAGEkeHe7Vsqrze1oxA-L0urvOwAx0w-FVsAJ__LMRBJbujwmSQ@mail.gmail.com>
In-Reply-To: <CAGEkeHe7Vsqrze1oxA-L0urvOwAx0w-FVsAJ__LMRBJbujwmSQ@mail.gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 01:25:51 -0800
X-Gm-Features: Aa3M54ozSY45d0Dv6wf4DFfPs9JKka1pVFXw8S0FSEy5tcxOVTqNFLHCGPzxM6Y
Message-ID: <CAGEkeHfVDCNoQh9TGPDMryY6Jd_wwMk11APekR1iWBCGEwT-PQ@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZPYP-000000002bi-3CGV
Subject: Re: [f2fs-dev] [PATCH v2 0/4] f2fs: require write permission for
 ioctls that change per-file state
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 1:42 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS,
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS and F2FS_IOC_IO_PRIO change the state
> of the inode behind the file descriptor without checking who the
> caller is, so any user who can open a file read-only can change that
> state. Each patch requires write permission on the inode in one of
> these ioctls.

Chao, gentle ping. v2 uses the inode_permission(..., MAY_WRITE) check
you suggested on v1 and splits the fix into one patch per ioctl. Could
you take a look?

Thanks,
Hungyu


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
