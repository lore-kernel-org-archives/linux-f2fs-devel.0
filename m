Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1EF606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L473NVj6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DMeaBrWu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Goy2v+IK;
	dkim=neutral header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=V62V8ZsM;
	dkim=neutral header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SGD5aSeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:From:References:To:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=+hrs+yXf8ITQ8WsVng9fD8ab3Ad+tsQA+DWRdDxq5Jw=; b=L473NVj6M9jOKHyE3I2I6c6Xxw
	qy8M30gV12cgvZdLVBuMtuPJXcOXn/HzdvFuc4hJti9fpV9/qP/3nyev6v1l13loNvUMOxKX3+omo
	k+XTiDPzwF0XinItbj/PBSrWnhpFyZ25ol1m6OkhZkDZ79lW/lfWeekiAjK9ttGYhkfw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcxKd-000000002cj-3A4v;
	Mon, 14 Dec 2026 04:06:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <barryn@pobox.com>) id 1xcxKP-000000002cU-0XKu
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 04:06:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=DMeaBrWuI2aXez+/gS7uecQGLF
 Bd19d7AsEXX90BX9v2K9Vr+eIJRj/HLsarE5Zdzc96wj0zkAQ8XiFAlX6dFJ6GaKrmbpLn5DWhV3t
 V7bb5gYJ4kXDwJBbm4QSM7qITdbBKm9Y6yPsL6DECsC9+FSphdlaIVk3gzFYwGYg+zhs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=Goy2v+IKJuupHABHfSIfM6jQwN
 xvoV+jA8cZzwlKg93fJMVirtbM6Y70OWsoCvL9Gmyv+bMMZc/3PDMJwwK/I1TNo36YsyYtQyzxVU3
 Vlv//Z0iSWodjScsfFOAsWX8OFfYzkCILWQjX3K+1f39Jw4FvQQaxW6MK21t/hbPFQW8=;
Received: from fhigh-b1-smtp.messagingengine.com ([202.12.124.152])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcxKN-000000004Kl-1ruX
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 04:06:21 +0000
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.stl.internal (Postfix) with ESMTP id B32467A00A5
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 23:06:13 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
 by phl-compute-10.internal (MEProxy); Sun, 13 Dec 2026 23:06:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1797221172;
 x=1797307572; bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=
 V62V8ZsM1mI3Oflypk3OEYJ9GYkoewNfc0/bpKeDmgPlAM8XM1ZndTKnREcjgC9R
 Sznsd23VCHJFjJLKuGjgtBOqLqgEqRbS8k1mgSr+MBtOVlAbHbMmua5xrL7Xbs7P
 jpL6NIoMPDeJJHZGtfx0d6JUKRqZHnJWpMJyEwcvBwjPVLfzm/J8g7nyHrJUDqz6
 iFROwbUlMyxZN8rJ/faeXsLaj8dzVDEr/Z/YxQ1fQ6NyB17aeK/x6AMFafSggCGL
 nBPLRiP22CbaqKrSyp2EZXpOpqdsmeDzBMrIXgy7MKSOUcaoJcP/sZj+mBHnuFTB
 OhOLeO3N4qrCI5dJ43OZSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797221172; x=
 1797307572; bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=S
 GD5aSeXutQt0KlCpG1TGpXsveSCESv3Q3l3LImXInwPHlsxxeTp8Ln/OAitYZ6n/
 SDeXlcHNs3Lfmb24B6GNSF8AtV546l1VhMc+IFOumt3p9zLeZxH6fTMbBfFKtzyu
 G0PTh4h5EYXm8ZnKYISdc8tk6rmCCVOJwNLL25h1Y7cSWm7bRik658/+1wGKc7+K
 mML+4uEvz6ROQqKX+skXd4A+SDGO8zjJi9VLIif8hKCTQGCbC1CDZtKlocMroQgN
 f+z4EEKtwza5N9AdHzDKrJGxFBjx+oJc/2cLK8HAbvv3fd5cSgWq2kajHrYU+qOW
 KV9t2szm2ylNaA+klFh7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797221172; d=pobox.com;
 mf=PGJhcnJ5bkBwb2JveC5jb20+;
 rt=PGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Pg==;
 s=fm3:rsa-sha256:pf0gxzjC/mVRIs4qvOnS5luAnJ+7I3HGVcTUdcjrkLjZSmw
 AMx58GdCn35TykZEQS7HXjY5Yo6/YNVCFGko0giwpfGYpuAwZfb45Ylsskdt4ZP7
 7Ek7vkoEslNkvpfALqB20p7kOtNoZ/UyEzxT8qmwuJsUCvfUXVPZvtJTn70nRuv+
 8lXdXZmoCIx9hvb8MAes1B/fi6AM9/uTTS37YAgiYXuRgNysIEEXkJfzpl95f8zg
 HTTTMp74UugCqgut+LTophdEOG8X4LRSjraEeBEtBEmlCGaJW9h+FtoQE5xaLmhE
 3al+tnVDFF2tKRS6QSgjGPjO8CuPNvjgX+XKqvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=14;
 hn=cc,content-language,content-transfer-encoding,content-type,
 date,feedback-id,from,in-reply-to,message-id,mime-version,
 references,subject,to,user-agent;
Message-Instance: m=1;
 h=sha256:TA22jqS36c/Ge87UKOM8oK1Zmk06JiPm1VNFZludxJY=:epJPtFnvmZpMqLGnjZRgt1lR6cjQBu3hTYrUy55QhpI=;
X-ME-Sender: <xms:M2sfa42DxgMUCwmFrT32VTSYgZHGc593ZVTBpxJMFI9ubktH-Ejwjg>
 <xme:M2sfa-4b5D49CCS6CRgLVRFJBUmwZOynjTguzm_d4wtj-vFcjJfX4AjonsVmvrd52
 I79ORtdGzwAxucn0xSGKcm9FjdVafwQGZuYeoz3n738d5pSHQHD9tu7>
X-ME-Received: <xmr:M2sfa8Tx8KP8o1Ljo_NLQ0mR7EPkluVNFd_AtR5E2GX6AfPaHok-SL_akuFIQCQxaGeHKgTeZtyKhTHZpjXechLGYCA9SIu1>
X-ME-Proxy-Cause: dmFkZTFz45CaMxG4A8054Zb0u1uYlaT3sQTpYJ8Nma+5OuvW+BishGPpz8oDcwnGRNoQ2H
 sU3dgGgx6C9t7P9HbIMxecQNmR0/aNHZhHzF0nd5FjizVWmN99oNJeEqoodc2nDWeatbzs
 DNHkhvLmbP48Viy3AUu2wzCpAz7BRfu+j6uxNQGQrCuFVh2UITO/k/YrSHhrjuEf5iSZL5
 0L8IFR1O5OsgsJD2iFVAm1ReOJuozM/nIVjsk84qtgiw0ExOxAB/AiCUufd6etTWUCPXLQ
 u7WbezVvS7lupCbilIT+1IOnJCoyTVwgbY3fkdaLXdRIZl0K1xrzVYacDLLa5JiZhlhjSl
 onAOPkCEy1CLrpibr55Kw8y+8CNP0ykEDn7uhOYsKwv2J5IyXq0izCKO3lVE0LGOrFS610
 eLtfkkgmLBNFIZw7/ObuI5fCt22zyIZeK0DHwImIT0vssgkigZL5hlJM7OW4cHApzrJLf4
 3lkbN0Q/dBUfOcLk2tFJMl6OTXjss1wSez155eNybuure0pNk4/pbiswmk2Wzj479K5Pq9
 JVnYLjDyWBkqiIk8ZvEcyBE1QRkZPRR7blds894q2tl5OtFgpvFLXkaRsppFcM6I9+uPZJ
 mw/VFQk37oN+XWxDfuwpymnh4eHPzHjhrurQU5OkiS+AdrsmEMjfBO/zqMPA
X-ME-Proxy: <xmx:M2sfa7VFK1Lhjdt_HMVMR2Kx17RFa4tomLin_pPqgocF5MN7TQAFfQ>
 <xmx:M2sfa5Hic1woLxosPzMsZJYeE91DSUsBnGUcbSI1hOxXvDcIv6wtMg>
 <xmx:M2sfa2ePkEHBT8_4RJJOZ5SLNJHQc96d_ziZI8E37RmftTsC548ouA>
 <xmx:M2sfa6qm8BnuHi9m7ypSl7nqJkDvnrwE3xpMdvbacn_UPV2aIwvdUw>
 <xmx:NGsfa3HI3ihRP5RwcfHutHwmfPm0ihFvM58ax6FkU9adUQsul29T4zOe>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 23:06:10 -0500 (EST)
Message-ID: <2909f352-ac2e-4f51-ad34-5f614b75b538@pobox.com>
Date: Sun, 13 Dec 2026 20:06:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sasha Levin <sashal@kernel.org>, Salvatore Bonaccorso
 <carnil@debian.org>, Vivek Goutam <vivekgoutam2003@gmail.com>,
 1155086@bugs.debian.org, Yangtao Li <frank.li@vivo.com>,
 Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
 <2026-12-13-1-daily-reply-0002@kernel.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <2026-12-13-1-daily-reply-0002@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcxKN-000000004Kl-1ruX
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
Cc: linux-f2fs-devel@lists.sourceforge.net, regressions@lists.linux.dev,
 stable@vger.kernel.org, Julian Lorentz <zsiamion@hotmail.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 9:25 AM, Sasha Levin wrote:
>> 6.1.190 works for me, but 6.1.191-rc2, 6.1.194, and 6.1.195-rc2 all
>> oops when booting.
> 
> 6.1.191 got 967eaad1fed5 ("f2fs: fix to set flush_merge opt and show
> noflush_merge") and 458c15dfbce6 ("f2fs: don't reset unchangable mount option
> in f2fs_remount()") without b3d83066cbeb ("f2fs: fix to avoid NULL pointer
> dereference in f2fs_issue_flush()"), which fixes this ro to rw remount case.
> Every newer tree has it. I've queued it for 6.1 rather than reverting the two.
> 

I just tested that patch on top of 6.1.195-rc2 and it fixes the oops.
Thanks!
-- 
-Barry K. Nathan  <barryn@pobox.com>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
