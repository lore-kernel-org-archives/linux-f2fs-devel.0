Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3C7606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CZT9w2tQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bT2kD+tw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ls7UDDMp;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhFImmiE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TRLEJUhvQrHRHvmA+Je6vPgkWr5fcWOx2QUHf8BbJ3o=; b=CZT9w2tQAANxR5
	HW4SE9u2uYFotLmyDDivs3+JrP8l1SMC4yz4byCxukX3B4ZX5kUaY5XytADKYaLB2TMZOr3u6jitj
	J/TU6SPTqompOV0VszXZvbg4soiEBb0pCy2xZbx8s4Qy1A0hN/Qt3mO/YVNRuuUdtI5PN4oUR8mVi
	x7Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcHgG-000000007s6-2kdA;
	Sat, 12 Dec 2026 07:38:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xcHfp-000000007rT-0Z8s
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:37:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tctNDh7WKJLYALYRY4IkE+uN9y+5zXrA4HAXbxi8gaM=; b=bT2kD+twN2d/5PMu1SPDeJNLdD
 6dfjMHvdupxfEVwP8pXH1hLrU9wH2nMC8y5mSvz8/26rYGbLtnTNqgBdsLi3uujX1lNNUX6G87mt8
 1I5Cn9fSZJ7CgoZbzOVih5LW2e0pvI112YB7iqJUKDqQLtU998MZSFOS144vMDs1OlcI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tctNDh7WKJLYALYRY4IkE+uN9y+5zXrA4HAXbxi8gaM=; b=Ls7UDDMptmKoLwzZkFJG/b+TKp
 GhJDUtzb36Y8zJVjOIalxaA4dk2EFVc89YqBar9MpnVoK8EwL+fsWHowrac4tZvtuHxWi46MsTnE/
 kPwQlhstRycVy+dzQHPgZYSPNqiUQCwf1h/INKmC3Eaa/rYzOtZwFGX22ArylupML+iA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcHfo-000000008CC-2sUx
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 07:37:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 587E44346B
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 12 Dec 2026 07:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF041F01565;
 Sat, 12 Dec 2026 07:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797061055;
 bh=tctNDh7WKJLYALYRY4IkE+uN9y+5zXrA4HAXbxi8gaM=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=dhFImmiELPR0famNPzpirnUWNzJh7eL0htaLZ4BoQ6b8JpTWeXk4hOEq9f3Q5I5ff
 jFGcnEeqHemc6iaqB8oeMXVugMo6FYXKozwUjfwWU15hReHCC+hsf+I5M4tEmA3FTb
 j58SMv++29tnh/7DzDE0V6Yi3SizO6ebvHtpkELagr+fFCxjKYXNDTxuKEllddQkUh
 HM2EdlEePg/TukIbkeMG0AC/ykcJgc0KA3RivnfbmqlrXI/5rQ3vWfwzLbRDvXr8Ie
 CxN6ClaM+x2g4Q/dzft8lJglkvtjf7cazfi8urm2SVdQ0HkP6ICs8sQ9LPZzZbIIK4
 POfb/VQwA1SWg==
Message-ID: <1086ef34-c198-4e12-b1f5-935ae3709544@kernel.org>
Date: Sat, 12 Dec 2026 15:37:32 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-f2fs-devel@lists.sourceforge.net
References: <20261210172136.1317183-1-jaegeuk@kernel.org>
Content-Language: en-US
In-Reply-To: <20261210172136.1317183-1-jaegeuk@kernel.org>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xcHfo-000000008CC-2sUx
Subject: Re: [f2fs-dev] [PATCH] fix build error on build (linux-mingw64-gcc)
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTEvMjYgMDE6MjEsIEphZWdldWsgS2ltIHZpYSBMaW51eC1mMmZzLWRldmVsIHdyb3Rl
Ogo+IG1vdW50LmM6IEluIGZ1bmN0aW9uIOKAmGYyZnNfZWFybHlfaW5pdF9uaWRfYml0bWFw4oCZ
Ogo+IG1vdW50LmM6MTY5MjoyNDogZXJyb3I6IHVua25vd24gY29udmVyc2lvbiB0eXBlIGNoYXJh
Y3RlciDigJh64oCZIGluIGZvcm1hdCBbLVdlcnJvcj1mb3JtYXQ9XQo+ICAgMTY5MiB8ICAgICAg
ICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGYyZnNfaW5pdF9uaWRfYml0bWFwIHRydW5jYXRl
IG5fbmF0cygldSkgdG8gIgo+ICAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgo+IC4uL2lu
Y2x1ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4gZGVmaW5pdGlvbiBvZiBtYWNybyDigJhN
U0figJkKPiAgICAyODkgfCAgICAgICAgICAgICAgICAgICAgICAgICBwcmludGYoZm10LCAjI19f
VkFfQVJHU19fKTsgICAgICAgICAgICAgICAgICAgICBcCj4gICAgICAgIHwgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIF5+fgo+IG1vdW50LmM6MTY5MjoyNDogZXJyb3I6IHRvbyBtYW55
IGFyZ3VtZW50cyBmb3IgZm9ybWF0IFstV2Vycm9yPWZvcm1hdC1leHRyYS1hcmdzXQo+ICAgMTY5
MiB8ICAgICAgICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGYyZnNfaW5pdF9uaWRfYml0bWFw
IHRydW5jYXRlIG5fbmF0cygldSkgdG8gIgo+ICAgICAgICB8ICAgICAgICAgICAgICAgICAgICAg
ICAgXn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fgo+IC4uL2luY2x1ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4gZGVmaW5pdGlvbiBvZiBt
YWNybyDigJhNU0figJkKPiAgICAyODkgfCAgICAgICAgICAgICAgICAgICAgICAgICBwcmludGYo
Zm10LCAjI19fVkFfQVJHU19fKTsgICAgICAgICAgICAgICAgICAgICBcCj4gICAgICAgIHwgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+fgo+IG1vdW50LmM6IEluIGZ1bmN0aW9uIOKA
mGJ1aWxkX3NpdF9lbnRyaWVz4oCZOgo+IG1vdW50LmM6MjY5OToyNDogZXJyb3I6IHVua25vd24g
Y29udmVyc2lvbiB0eXBlIGNoYXJhY3RlciDigJh64oCZIGluIGZvcm1hdCBbLVdlcnJvcj1mb3Jt
YXQ9XQo+ICAgMjY5OSB8ICAgICAgICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGJ1aWxkX3Np
dF9lbnRyaWVzIHRydW5jYXRlIG5fc2l0cygldSkgdG8gIgo+ICAgICAgICB8ICAgICAgICAgICAg
ICAgICAgICAgICAgXn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fgo+IC4uL2luY2x1ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4gZGVmaW5pdGlv
biBvZiBtYWNybyDigJhNU0figJkKPiAgICAyODkgfCAgICAgICAgICAgICAgICAgICAgICAgICBw
cmludGYoZm10LCAjI19fVkFfQVJHU19fKTsgICAgICAgICAgICAgICAgICAgICBcCj4gICAgICAg
IHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+fgo+IG1vdW50LmM6MjY5OToyNDog
ZXJyb3I6IHRvbyBtYW55IGFyZ3VtZW50cyBmb3IgZm9ybWF0IFstV2Vycm9yPWZvcm1hdC1leHRy
YS1hcmdzXQo+ICAgMjY5OSB8ICAgICAgICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGJ1aWxk
X3NpdF9lbnRyaWVzIHRydW5jYXRlIG5fc2l0cygldSkgdG8gIgo+ICAgICAgICB8ICAgICAgICAg
ICAgICAgICAgICAgICAgXn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fgo+IC4uL2luY2x1ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4gZGVmaW5p
dGlvbiBvZiBtYWNybyDigJhNU0figJkKPiAgICBDQyAgICAgICBkZWZyYWcubwo+ICAgIDI4OSB8
ICAgICAgICAgICAgICAgICAgICAgICAgIHByaW50ZihmbXQsICMjX19WQV9BUkdTX18pOyAgICAg
ICAgICAgICAgICAgICAgIFwKPiAgICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgXn5+Cj4gCj4gU2lnbmVkLW9mZi1ieTogSmFlZ2V1ayBLaW0gPGphZWdldWtAa2VybmVsLm9y
Zz4KClJldmlld2VkLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+CgpUaGFua3MsCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1k
ZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQK
aHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1k
ZXZlbAo=
