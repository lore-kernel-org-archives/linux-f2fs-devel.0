Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D18606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SAHYVxTw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PorBqp5S;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Zba8+UP3;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J01czVjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:References:To:From:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=j4ml4Uoffg7t3EoKGAWVF+ihqi0yh5A9DP+izlS50Lg=; b=SAHYVxTwF0TBqiO0qt++BE146O
	xM5dxaCTTJ47c8aRvEUueaMl+Xh1SsgIQRf7L5zL5lseoSAS/akYlvNbkXHzI1pvnfNZhMLdub8ex
	MHszpwDLXz1k0raFTZ3+ugKIw3hfSMzhPxmdEpPHaG0QruBT3BRvhpIrtMuJeoKv9BiQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjDgU-000000001Sa-1Bsd;
	Thu, 31 Dec 2026 10:47:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <krystianmkaniewski@gmail.com>)
 id 1xjDgS-000000001S8-48wB
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 10:47:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 References:Cc:To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=; b=PorBqp5SB80sCetWTSVYgqZlPX
 G5oAuW0V3uym/xmHFVIqJ4phFFAjnVaUZjvnIybGH7leUa5DKmiQadxapnrPKstgOqSCv/A6LHfzw
 ahFCEUICO/yTT78k8i25y80cPMsVYWDkykdc1/3TT6Ny9KVypyt+Fw/H1QYQBM8yNmU4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:
 Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=; b=Zba8+UP3xYsedXSKDJvue+oMuf
 jAGjwNS2CVIb7Ojf3OaoH7k7jT6WUjOLF8jV/6tRvIrYPiXx4LjyX8FWiG0tLnXti1RjVCfp7te+m
 I6BKB1UBatORtFFUtlGV82E3oVmFZdr1C4rC3OWhjMH9RyQ+uzXj1Hr4+qT6DnUL/NJw=;
Received: from mail-ej1-f42.google.com ([209.85.218.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjDgR-000000001WO-1btv
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 10:47:00 +0000
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59fa9b695aso1158899766b.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 02:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798714013; x=1799318813; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=;
 b=J01czVjpNZkyfmhj+lGsnD85drKc/PjGGXlTGYjMuLy5/FxBeYclSBYtNMARgmYIP/
 vUGQmS6rEmsPgsWVcTCT0cRn5ydfoCEyCEQ8svXQruvu3a5VN004w2rqD2m+XMGZErXu
 6AixrGfP30+TryvmDGlkHvkxF3RDc4+gOFXnyrg6IFeJ9OU1RT2SpquM2LT1srBEHnaZ
 vmS35LiqYdnn57E2wgwDIQ0z0JOvTa/hV1jQ8HOCAD4lJBe0KsYRV5B8RpABnEpNC4te
 FlXfyEZAeJho4T8nX5+tW6I2kLFeyqvCh3aIHxpzlS7TveVk5Q+By5G6gnPFAiyVSm9f
 6oog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798714013; x=1799318813;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b2dh56kllHRGa8Vs0LeOX1PM8OVpKgTrCUbNr//clu8=;
 b=WQfjfDsnQ69AL9iFWZiOXGnbvTgqBiLxR/gz0F6BAxZH/VOuU2PcxP/ZGmpjT47ESk
 U4szA5B6d4/1ocMYgvhEIYTZ7OltT84WNZlfBdCz2xgQ8xfZ5/d6BAEZsVNxOwD7+HH4
 T88z0EfDT4uI9fv1cso61OdSvEg7/GJwXkKuypGT1GGwn3krxJOxwU5PdsMuxY1ekSPy
 8on1Mf+HPurAr77jVGE3m0DXxts5FG21Qgv8EVst/tZs5OsxQaDrPpyQq1GZGBwUjAZy
 /GTwJilKt1rleWu8O8WFOknTDOAmZtvtNoXuY9qIRgFM+jxGynpXJoB54vljwi/Sah+4
 Jhtw==
X-Forwarded-Encrypted: i=1;
 AL+hErHegVYSXknLY5EGH72jl1+vKpxpIhmfvMg1k1sm2XHlffciMH/wX4mE4IW8A608DjL5uo7WYeOzbqC1lYiTKWE1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFEPo6N5JZHdPd6x/wWmgQjy6TRJQnawgsm6RcVM7Xn/j6zef+e
 vbjmviId9oakVAZZBv9/pSDLjgiw34YzWRJ98CaMm3RvEm8VEI+8njzi
X-Gm-Gg: AZFdTZeTrbB+8dCKYPy1EuuExyBeer/r+odRWfTPoeZEMb8uEGNG7sAGji/JdsMF7a5
 HknvzW9CPv1mpZK7ZxfDxJNh/Z0wgbKIvh3BuhxLCOVrG5xcc4SZ/+x4/TpWsgEhpE4S90lGlL4
 gz+2WH+J2DRuI6cDXwn9poMzJ2fHqwGy8hoOulhCAxhXeanCo1MRV7HfzhMtTasMv7P+pnHy1sp
 MsbHM1RdZ+XMoj0Pd3mN9+isXNwhL++p3wNJfuNfT2N83sCvnzD22QayMofpEyu3lQ5gue/fj7B
 xs2DdJWIxUV4iyDh8wqxQ/eCeHmWAX8w/LGLJZ5SxMMhY8jcBPvCQSJZkSrArQQjNYxadQCKfbf
 GE1w9r/Nnqz/xzQbcfm8q+QC25z1H/Ps5wZnZtHLJUTaTceCG6b4yoDWByA3zfAPf0yKof+EWJQ
 0Oh5OyBk0u5qbtccbtBNIVf1drrEw4wPrulqUe5wfIKT+T97xIpRiMaPtFYda4o9SY3r/iFXlpe
 EBupMzGBZ7J7KwokRyDTggWK8HrKuSBTSiWvDbJ0uRwcZ7dsBFBl5z0QqOIENy/YC9BE+40zqe/
 GepPSoWgewNDRbPoO3szHfvImP7bLeol9Fwyde49mYd7HbI3csUKhfscvpjpxA7ey7sjTABGLuD
 DENsAPgB+6wZki6s7xzgiza2Lqk1xapCZDyi1EBOEGB5aCuzj66dGkCZ0g1zwWb/JMYUtI6V4uH
 zyN0PasccwGeVZDgUoOGs3mm7xFHfk3FUoYID3P3gcJrYaTncFB2ecMdox5xKVn5tyo6iwlJY3U
 uUK6QmMyaGJ
X-Received: by 2002:a17:907:72cf:b0:c55:f8b6:dff7 with SMTP id
 a640c23a62f3a-c59ea82657amr1816892666b.47.1798714012449; 
 Thu, 31 Dec 2026 02:46:52 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl.
 [87.205.15.91]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca754sm1085910066b.20.2026.12.31.02.46.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 02:46:52 -0800 (PST)
Message-ID: <9e80076a-0e1d-4d78-bcba-cbe9a1aa3397@gmail.com>
Date: Thu, 31 Dec 2026 11:46:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
References: <179836388405.35864.16810262343044717981@gmail.com>
Content-Language: en-US
In-Reply-To: <179836388405.35864.16810262343044717981@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjDgR-000000001WO-1btv
Subject: Re: [f2fs-dev] [PATCH] f2fs: initialize io_sleep_time when
 current->delays is NULL
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Taiqi Ding <yinshibai114@gmail.com>, syzkaller-bugs@googlegroups.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-2.5 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 27 Dec 2026 17:31:24 +0800, Taiqi Ding wrote:
> Zero ts->io_sleep_time when current->delays is NULL.

Jaegeuk Kim has applied this fix to the F2FS dev-test branch as commit
1c5418507a7792b76a073ac8e6bc603ab3dd4fea:

https://kernel.googlesource.com/pub/scm/linux/kernel/git/jaegeuk/f2fs/+/1c5418507a7792b76a073ac8e6bc603ab3dd4fea

#syz fix: f2fs: initialize io_sleep_time when current->delays is NULL

Thanks,
Krystian


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
