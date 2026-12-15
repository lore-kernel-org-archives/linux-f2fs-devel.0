Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06D0606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GWD6uJFk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fahiH+Vm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NxVloy1k;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S2HAwwoA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:In-Reply-To:References:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DYEUvb1cR8fyi4BUWbvHKMvV8FQ5cSpq6lqICA2SEwQ=; b=GWD6uJFkvYrA4u
	Y4hKI+EOEJgaZPUJH4X7ksG9atJ43mC6gfgD7XTX0lxEm6QXtsmnkQ95YBqPJ4hH83Ian7SZpgTA1
	GWpGwf2P61gfdp8w1c/PEQNtJBzptvNZj8vDtsyUlWSz1Az2e6GjJjBpEDeyvyCbXbyJvv1LOCN4u
	UoI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdS5r-000000006sk-0JyX;
	Tue, 15 Dec 2026 12:57:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jprusakowski@google.com>) id 1xdS5p-000000006sY-3xMN
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:57:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=; b=fahiH+VmdTWblstnsS3o2/R6Hq
 C6bLrzrq1qKHpyhx9Vc05+4IwlXtsca3o5FKh2H0U7W9ukpEZLzslUDsS4klXTwoXDuMr3N6rRNh5
 kCp0Um1qGfBwm5chG81k1zOcCGFCfzM0K/PSNs4BjCuSDrcQqhsolYSLoC3QQn9fpI3g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=; b=NxVloy1kA+uyLbVcQAyqH4P+LX
 GNW1csMuyovvA9rLkWYDA5Rga+MQePZlcdn8iw5tRm2VUZ+sZ4ae78SlCag7rRBFeQX1dIgzHozUG
 EkjKn7GSoqAnZJ7Zi5e/L6bZ0c2Noi1l75U8WhY6oGbtnFfWVVmNRBrthhjeyZVvq5hY=;
Received: from mail-qt1-f180.google.com ([209.85.160.180])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdS5n-0000000020a-1cUL
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:57:21 +0000
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-54492d8a988so283931cf.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:57:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339433; cv=none;
 d=google.com; s=arc-20260327;
 b=nJMopotXD7OKluTqhEZC/TQEwFfnNH4EyfEELZntVqmgQiWU74pVaNgLY61c4LV6S2
 vbQtjzEjPCPXLCuZAT+S2JiEgB2NvKnjmYMgXnOuWcGYWHPRTyTEkfmUNx+4Z4WJXToj
 AKHFGoirYxrf2ocGQXUbVlvo2xz0V0TPnTdEALQQluFzfEJSayElTFx2EI+SnwAylXiq
 CrndctmAeTpHgjcZhR/azCZBhGZMHMTa7mjIZbhHhGqu7pAqmuCg8D12KSKn9SyVon4/
 EZgsSQXwGPg/RjI9MPWxJhwy0hDHTW0qPBibiHANTYnpBvg2kjxab0V9Pi5dwasxy1gN
 K4uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
 fh=QPX6yy1NntMtbhFyp9RGem/2hLoqtiuJloBRIcLz/3I=;
 b=iD4RJJFEftSXhT+QPandFfJCVblcifrtEAiJG//BPJfPrl+1x6GYZfU5HhkvrQLv04
 v8J+G2AAOEN0XgvejXNPLriiMk/vg4+C3ppcnjkdYUTPyFsRTn2KpsmLPKr4uK5ifSG9
 LwrqrynMBEaAjWyHSVOnxFpx3DG38M0CQ+6zCNVcoGSnWiVrbLbXbdqNQinBPFUOnXh2
 0avMnez/zQFPG/nFcmczzit1dIXcDcTd05ZuXvWxSO6141sKSpvtsMMFigilfIQQ0Ctv
 yL37PgrZ+pxA5bBAojWp3YCiqBIbGII8xWDznaG/aN7Twvqdmye8mgbdaezQ4VRcQzGQ
 IsVQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797339433; x=1797944233;
 darn=lists.sourceforge.net; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
 b=S2HAwwoAutGy/HXh1AYSyQcP55AxrkciRH3Iy0z5HwVYeX+birVnVFuSj2+s9gEVfH
 B+GObMpwwIKf6yOzXbeKClw6jNTALognW4qOUx3FcRHnr1ftYqqtT1lAWHeaWW1708xw
 mrg3JvkbN72JlkriE4LcgkgwvYjIwpBFDMnxJR8jhpeASqPdwu88Sj7g664+h1Bzk+HX
 nQY+ZwEfe3PsSDXoxa/5cJolKgeMavWw+/p4HEtTZXHFeC9nJu7vZpe1WXCyvuEKSjN+
 ocaAJHcHba8Gpk84fTmIyKE5D/0OwopDLM5UqJl4Axb7n6/hLALPEnSQ/bpeYtBqhuOq
 yY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797339433; x=1797944233;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
 b=cHtIQOgIIOlf/Fe7HEmdCB0Db/mDzmbLNwZhiyjxy7akmvrgAWYQvomL/JtK02TL2W
 mDTZBn2MW88hvtLsYUFN/32K0tOWFF2qbXsfhqubIlHOspVOPFZ7WEMi7EBhBaLgBc2m
 HxuwlwDk8lLtMLhA8RSR/x18WAr26Hj+Y2PXXZPNB8bq6OlKZPykwQA6QveKk40VBKNx
 2nkZWOanXbrMsFcv8avgHNVJI8jdSkdG9QjmcQ8+NKQkdKF0cn5+B4G7fezbkgkNnvvT
 IqZVaokpLfFeXC4fF/dj4UvV5O3Z3FwC0M1ERYzWKuE7jwsqD/glHqlwKR4pEaww16rj
 rj5g==
X-Forwarded-Encrypted: i=1;
 AL+hErEAIukuK6Zw0Z7HrX4B9cnnBqSRdQsBXwiIiQA2lRnGpLUCTr0svSvFYR0jq1egJnKH/xOhBcn9dpSkIgYDT9Et@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHwcIGzQvL4hPJexdJ6J0tt91i0yxBNRXm9P1Yqxzq9PkoEHYx5
 EEkS5rwBgxMWh+UPykDTIbQMQBaJCjGVkJ81iTjprekGmlzd5pnYcwraH2QPEIcFyHujrIpcg/6
 TVrTiWEbPLufPDQ91qRM/db3+tv55dHNBvJ3ArFFF
X-Gm-Gg: AZFdTZfICQ6jdk1JEhWOjlB9Sk7GD6leT5nsvWK2Uf3r+J7wwymMZXxoYlv7M/E4l8d
 B+r585wBrmN5GzAIq6UWk/lZ7KbpW2+Zwp0wkoizMjvz/Uq3ec6EIA2zydB5YW6rB4cQ0ZkKTW8
 CKuKLL8tPtPMkCGC89WbJMzybVifgQP8tijVCLhe3z1Im8N4SESptNF3x7MaOC4P9p0MKditVMQ
 M48Vp0AojFr0QZ7/YV9w79EpCedONWib5SH7XQBJQIsoqE9VK3yFZXa60M4geyUvo+rWxUioWkR
 z6hLvEbs5mj6qDaDk4eLeXLPq9uNyHAL8yWdTq5LsVCBnLf9yulhllua+3CLbRRBRPgfdLS24XK
 VSPF5zVfh02DSFn/doCNnL0HuMyB60Oing40YllwZoGvGTk6Y6aqV/WWA6ug1qsCiF4O6/pBzWE
 busskMn1pHzRA=
X-Received: by 2002:a05:622a:a15:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5602f3810d2mr9409761cf.7.1797339432962; Tue, 15 Dec 2026
 04:57:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
 <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
In-Reply-To: <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
Date: Tue, 15 Dec 2026 13:57:02 +0100
X-Gm-Features: Aa3M54pp9XaY604qGyNDALNgJGUyHctIQTkG87IXIdAJj-GFvyBjs_PzL8gzp5k
Message-ID: <CAHwWncifGjHeECJ15kZTbOuH3ASxpAKKEjU13usbD83b3Zxs6Q@mail.gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
X-Spam-Score: -7.7 (-------)
X-Headers-End: 1xdS5n-0000000020a-1cUL
Subject: Re: [f2fs-dev] [PATCH] f2fs: detach remaining IPU bio on error in
 f2fs_inplace_write_data()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jae,

This patch might fix a kmemleak issue I've been seeing in the
generic/475 xfstest recently.

Thanks,
Jan Prusakowski


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
