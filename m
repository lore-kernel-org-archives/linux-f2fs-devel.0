Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38E7606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lt0lVJo1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QvqREmGR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AyQBOcw9;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQQXLFD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:References:From:To:Message-Id:Date:Mime-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=u4nFiObAho4JxoqE+Am3n24haMLOS6jRe9TcbjhOXb4=; b=Lt0lVJo1f2mwAZYYyxYqiZWDA6
	DEjlovOliHQpKkpZjE1vR81G4vSvuhSnaPgeCele9OohQEzRAAjOf5n6eB/aBPW61o3sY/wGp5UYI
	E0q0HC5ftJugB0othQLFIU+dQelHoJsD39xsO/6P5gg0cTt2rYcgy80X1Tin4g5eX5gg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xckTI-000000007UN-2hti;
	Sun, 13 Dec 2026 14:22:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <vivekgoutam2003@gmail.com>)
 id 1xckTH-000000007UH-2qtL
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 14:22:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:References:From:Subject:Cc:To:
 Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=; b=QvqREmGR1q1jrWpaur2fMxAjRS
 L1wgrrOO40zNPsGg6JgpWYSUA2nlJFwG1StLKBJMoTfJXhDF+TO/A81RfBwrCWLGtWTPNoA/r2JaO
 x+nUVcn0CTyk3hEBmY3dX2NRSwt/z0pm58r3gZGlxsyG1/u6MG+TG51bSn+xkewPoFjw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:References:From:Subject:Cc:To:Message-Id:Date:Content-Type:
 Content-Transfer-Encoding:Mime-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=; b=AyQBOcw9VaH7dD8RrfM60WhGML
 5GdTx8RmEE40b3ofaKepNaYd+gUDCOj2HSUpCkq6qZBteCec0OSkWicI6VrjL3O15EK5oTQbyMD+i
 saGiF4FBDqOO8UsCnjqpsAaMpLsJh5V4gfI1IZrKYfY3PWOD9sI/FJkoVvegoZ9qDHaU=;
Received: from mail-dl1-f49.google.com ([74.125.82.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xckTH-0000000088t-1Kk5
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 14:22:39 +0000
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b546061d58so5975559c88.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 06:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797171754; x=1797776554; darn=lists.sourceforge.net;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
 b=MQQXLFD3Q0tFNF7ZItRzpEXvMHKU/z2kYPR89wQr1sacprnd7SSMbY9yBhQkMTpnaP
 E6h/ZwL5gswqTux0CceroqFmeeL26zwBblZEgr2WHakNnEXudkSPNIjOvCMQAHV1UI/i
 eDyDbcGrmytuZWD6VY3YCGnm8a7GgX7SNHIfq4PxL2l4P/7ZFSrdaf+nmuc52KezALrU
 XKGfNCh5iQZ9jqcIIq0DBR6t7wX+A5crQ3lWPXe0JoG2J1JnNbN63Crhfg5wLs0L5ji1
 Ne9DpQGi9iL1l3BkUKlrFIVRKEllHufz9BQXPU1dVuGTvuSe4X3Tta9jbLfAcS3y6PaQ
 RK/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797171754; x=1797776554;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
 b=XhYqydEZ/I3MfLsZcchEbkta68z7dfbJ5efKUeCN1G70s407z7yrTGHT6BUVQxLj3R
 ks74j0mgWGxu3P3OJp5jPWyACuWCeqXTolvi7kqt74EsH7MPws9rmmaFUYEhtkfyk350
 8jHwZtzk7SmQIZFKVVrBfJxN599Xw0p4G0VyYqDiy24j4jeXiYOUhbCHFVx+cJkHXDUf
 Zj31w5OTOAkpwIghyD4WVmVMFvQBn9hmOO2LBF/ievzIjRRMOVm8D5uR6W+vHR0Ke8rQ
 nTw6sCxZzdHyyHYpBW11oOtTg5CT8ZX+1rKP6WFecqUdNwHzbApIFc7JzXG0SUeKN+HU
 qmiA==
X-Forwarded-Encrypted: i=1;
 AL+hErG8B3UNvH2ZQIQYdO9QYYzTauosH4mptxB6D2PDXBgodGRLyZQ4QFjplTBcuiJVuACwxzVFi5JJJj6Bw7zxQ4bE@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8lz8hcLJt4cI45A0eWHZoHI0nJTvGqBHZX3H2NOuyD4BlFamyN
 BEaRJumzESfSU2GnjZNGNYi4jaC/bI2IoGcBnPbfoOnc5UfUB5E/TyBZmpSzb/9w
X-Gm-Gg: AZFdTZeLgtK1nMvVpRWo+11ZatzV/xIwsGlHDC1ZLPSLeYKnw69WJZ5WwGn0JAoClWX
 3NUvdjLKtXfMdWN8teM0VU+kOP5FpVVqIM1DvEaTtqk715aBwt7qy5XvxtYVZZs9W3OkH0lCnkr
 YcrNvTvaa4JSM/bwmawv13T7Gdv47InZN56xnj96EALqPiSEf9OIM3EMjVKAmFL7TJOyFbXLJiS
 z9FLqEHvUW6zEQQ7VWK/hN1Mi2XeuMUs3lokNcK+IuGiuGBPbn2loeGHw/DooQqBeTzXX932Mak
 GPd3yrv1c6JSeb+1V7BalvodHDJq97bDLSlBOzFtzhHRLrwdzAllkYZh+StPXX6qjlNFwyX29aj
 HJ3ImnDe1UmevUn+mEh0fWMiz4Uw7Oo/A4pronTjk8cWR2QnYpUvmjDWZMAGb0HUjUnRDuPKKGO
 pGgOPxctFnd6ZEOEOighJurRt0nezuYBrwbHjG59rBFr+xACG1EtFxfh43E3N1hmd4LHpWNtjEd
 XGJawwDHE3UJ+52OZNCi6gGscJX+RFrPd5RM2N2AOmceyUZDs6cFcmR9HUQfTIOy4KNpGqxXqou
 +qbniOCAmtj93bYCEdVKYUjay9K2EfgGsQ==
X-Received: by 2002:a05:7022:b15f:20b0:1b6:19f9:2320 with SMTP id
 a92af1059eb24-1b62518d2e5mr2768976c88.10.1797171753704; 
 Sun, 13 Dec 2026 06:22:33 -0800 (PST)
Received: from localhost ([58.84.61.184]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622138eabsm14438020c88.7.2026.12.13.06.22.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 06:22:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sun, 13 Dec 2026 19:52:26 +0530
Message-Id: <DNJO7QT3MWTP.9WSQMSK27SC6@gmail.com>
To: "Salvatore Bonaccorso" <carnil@debian.org>, <1155086@bugs.debian.org>,
 "Yangtao Li" <frank.li@vivo.com>, "Chao Yu" <chao@kernel.org>, "Jaegeuk
 Kim" <jaegeuk@kernel.org>
From: "Vivek Goutam" <vivekgoutam2003@gmail.com>
X-Mailer: aerc 0.22.0.r34.g0d169b79
References: <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <axVpbm27YlkFOcTe@eldamar.lan> <DNDWBNBD52G9.29MG8F2FH2S47@gmail.com>
 <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
 <179714354022.395102.7075582235184726101@eldamar.lan>
In-Reply-To: <179714354022.395102.7075582235184726101@eldamar.lan>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xckTH-0000000088t-1Kk5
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Salvatore,

On Sun Dec 13, 2026 at 12:03 PM IST, Salvatore Bonaccorso wrote:
> Vivek, it might be helpful for upstream additionally to confirm if the
> problem existrs as well in the latest upstream mainline or at least in
> the latest upstream stable version if you can test that additionally.
> Could you have a look? 

Mainline kernel 7.4-rc6 boots just fine even with ro in cmdline. I
compiled the tarball from kernel.org with the config from the package
linux-base-7.4-amd64_7.4~rc6-1~exp1_amd64 but I'm yet to test stable.
Interestingly findmnt now says noflush_merge despite fstab not setting
it. In my earlier tests with 6.1.194 I tried setting flush_merge and
noflush_merge explicitly in fstab but the crash still kept happening
when cmdline had ro.

uname: Linux devuan 7.4.0-rc6-f2fs-test #4 SMP PREEMPT_DYNAMIC Sun Dec 13 12:40:44 UTC 2026 x86_64 GNU/Linux
fstab: UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6  /  f2fs  defaults  0  1
findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=on,nogc_merge,discard,discard_unit=block,user_xattr,inline_xattr,acl,inline_data,inline_dentry,noflush_merge,barrier,extent_cache,mode=adaptive,active_logs=6,alloc_mode=default,checkpoint_merge,fsync_mode=posix,compress_algorithm=lz4,compress_log_size=2,compress_mode=fs,memory=normal,errors=continue,lookup_mode=perf
cmdline: root=UUID=3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet rootdelay=8 rootwait

Thanks,
Vivek


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
