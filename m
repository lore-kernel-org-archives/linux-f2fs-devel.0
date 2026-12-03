Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225AB606A32C
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A8O7fg5Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BBJYhXLe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RsUKquHC;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdoTOprX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=lIWcZovw0bQ1UOzzOsZUDnmVdZ9gdqT4N3OHWZPPLOk=; b=A8O7fg5QN+aHC5o5hRUcGcqXdt
	9jd2rOs2Bpq4ChpB3iJ34/O8LcDnWXQSH/DkE1eSKN1h5l9sJifGOk9gR/86DgSs8C/+/oe++K+Ws
	JCFa/eC3IMd4+xuGSkwf0YvbNtjUCM3o2vcAMCnW0vw0KwIx46u5KC+IzCSa9BTtsrX4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZBE7-000000001Rc-3XOi;
	Thu, 03 Dec 2026 18:08:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xZBE5-000000001RJ-3JuL
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:08:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=; b=BBJYhXLe8FD/nfffYymDbQs2oR
 0123FKkHqRVgfYcgs4GB8z5XJ9zEQeoFhNWM9pjGWoRjrlWyroHJfRF8bDdimDh90YhALrFpoijPs
 SXNAAswaugquw9VSf0hVjm/OME1XcJiaTmA4+bcz+yUQZnuNSJWumHt9g0nbJtbtEwzQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=; b=RsUKquHCpN1xtyumgsmggzMBEQ
 MlDFr+WjrKYekdlorVqZCz4gVDiIihDv9SmELY6mIqpp3f6kcrlSAcXx1ZB1YCanIAJaC96D/TvB6
 Zf2NCy+wMDELOLXGMVbMqjV9QhupXT2/nXa+0CIB2zQboBBAPhHGy1uN8djTil9/LFsE=;
Received: from mail-pl1-f180.google.com ([209.85.214.180])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZBE3-000000006Rg-11FZ
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:08:13 +0000
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so1266205ad.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 10:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321285; cv=none;
 d=google.com; s=arc-20260327;
 b=EQaXOCg8j0c5j9LJcqjhmWb+CPqwSemGNvAf7kzVugbBVlwSA+vel+2b03ig3MH6cA
 /epN3M24bwxdatB+7qtlJmZ4NrjC3Kd9LpnSCzAIblfR3mqF1CKebvhBb8vU9c+6sxBM
 3fEP0Hlheaim3KQlp4q/FSHx9QVGt4yg6DAsYwYRq8ZUigAkY+E1oowmnggQBiI9IKbf
 AGSteOit5QvjD+TxVoObCMUgOcm3Gb5k2cGEHeghvwIvNanF0c3fnIkZc4DnHwzaKYbk
 Q3VuNfIqIUj+yQy4Ij4BMg/M0KrftsFPB3Nf4EqubSx07vO/jCfMSsuMs2+QcCRBIGli
 lFhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
 fh=w30e7l90U4ZDxgIEPEs9H/Gf1GoI/OFlkYGloakVaQI=;
 b=MPtA/+jBamaoWG5K6GAro0HKNQ7mqQa0UifEdzSOAc0BQUktQ+P8g+4RwWb2ksn2LI
 YrfR5rw35CfKYqkfnxFNkrDaae5vvlWBhTkY4Kf3yBOmt15hoHxzj04/3M8Ll/zC0c9F
 /ETwaEigjFh5mhl5lrQnBxa/T3wxFAiUUDL2zUOA4dhciT9rRPUaNEjkTmYze24m+R7H
 lk3nPqY83bAbp+v2eVggZGm2ozs1SwHgKcfcNmELJAXBqqMDAEy7NIJNNtqynozeIgth
 PF10WO1bCj/KpQ0L2KIFy6KsfI8XC4QXXEf0vnhP7V8TNd+d3oezaVuzQ0c1PpwLMAVa
 xNFA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796321285; x=1796926085; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
 b=wdoTOprXjAO2ko8pOsju+kLzWel8nkEV7Szx31/wU59gbg1s8NIJuFeW4fnqWgQ0pn
 3JiOvOe6z4iy6xobXckaF0gs1/VP7lMIFK+VcD8eLUpHJKT6fyGNoKYOMQdwn44Ixa+/
 uv6y8En3fqlL9CSaal98AT3PwOm6qpp6SQQUSeMWwK6HKIJX/raiFaUzhnIAV2sgKYlg
 dY8etoWJmUXQ6CeWUq19rqHkEJNiS8Hr5ExmtMnNK9CPJ183hS9daIeNurVPzKSHNyop
 ktdxED/1V8jAhbn5oIDeIc4LVP66/0+y8no0colRCDobVUwxf8S4uwwDUpe6b+4TBXeA
 TjsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321285; x=1796926085;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
 b=QdDR+IoT+sJLUdsuJWyvDXIycw3h7dd8IaeMhvQi5ojX7EHT59wdbY3r91UoWYgDak
 ivYasR6vNZqwUoW98igww2GRTZ8WhdEFOi4K+kCUEUXaWlDrnb5s7sr5KtVstvccFXuq
 49n6ptYD8wfGt8HRG6DWXjkz7L8qcjLVhOnuJXrXxyc+Wxyr6qXlr1yP0y/EEMJQ7BEc
 2OTvdblU73cfvCe2XT/1Pl3yRKux9dV3Ue5kgtodP5phaKMsSR4IKrv7KeTMEw76QCwK
 qBbjxac9FTEnwYX64bycdQo5ZK0vGhc47nUvUCpMY6iFO17ZNvr773qERivLqXXGa8mV
 9sqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFYVVEgYLVpZjZKwJWCCuJs+dlwMo6gyUjidfIfTArMANt1bWkyG0X9mQf17gHKp0AM22J967qsJW+PPNKr9xoO@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8WFsJxneYQJXcKhbQ7/eDX42DyLC6cTosFaDO8QeY3TIcX7oPi
 19m4ZSjaI9z+0VkuPULh3ufcTC9m9b36Uit7wauKoEi/H3BS/GRhKbGtQlJWGcr6Ndo8Cbckluc
 WS9/1DPXNwPo6LqMsJYjJDBofUoo21/k=
X-Gm-Gg: AZFdTZfBoI6VcKM1uxlfVpfG+0PoySCQlN41PqPi1JSCxskJOQ6D2pLz8Ys0T85hjbW
 8gNeA6Ye6NDZ8e6Dc+QM5thODWhzaIiE9hSxUDzYVf6Y3qUXQ3wRozTs8QXWVhniGQUsudflvjk
 s/wPsXE+oCv1yA4ODuZSc8WUam3SK0KW37GII0+fI4AxaUtwACyiW5pGHDH8yAnb7C4R5PtCdhR
 dTC/9QMqEeYvrI+paG3t5JQ5CsYOJsRq+v3uTq1bi+dEAEjyQwKsKmiAUjF4NlXTfThR8e0Ijrr
 Tyqk3ir8t27Kxu/o2cmaaGA+/LXRhfT0JS6Pv0O2C4z5IZdkI2srm8VJXo6OG2/oId65fmRxDlx
 /Ra9+bvRqnV8EEbCDnj/BGzDazsIqnv3B3dN/nusv9a6GkqymsUkOrH9im8lIz1DT7R8O3so9x8
 3ABThcm2i6WYKkyrZaqmXKhyU=
X-Received: by 2002:a17:903:acb:b0:2f0:25ea:8fb7 with SMTP id
 d9443c01a7336-2f03f0c19f1mr431908685ad.3.1796321285491; Thu, 03 Dec 2026
 10:08:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-11-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-11-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:50 -0800
X-Gm-Features: Aa3M54o7xY4K4Nky_x-88ZolHBPMvMYP235po6eOCRs60zlrW_D21RfywqdxGt0
Message-ID: <CACOAw_y0dgnQNowTXcGCwbiYTdzgV8utuXoXGQH_9-zLNrHuXg@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZBE3-000000006Rg-11FZ
Subject: Re: [f2fs-dev] [PATCH 5/6] f2fs: atomic: fix to avoid preallocating
 blocks in original inode for atomic file
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Daeho Jeong <daehojeong@google.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjEw4oCvQU0gQ2hhbyBZdSB2aWEgTGludXgtZjJmcy1k
ZXZlbAo8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+IHdyb3RlOgo+Cj4g
RnJvbTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgo+Cj4gZjJmc19maWxlX3dyaXRlX2l0ZXIo
KSBwcmVhbGxvY2F0ZXMgYmxvY2tzIGluIHRoZSBvcmlnaW5hbCBpbm9kZSB2aWEKPiBmMmZzX3By
ZWFsbG9jYXRlX2Jsb2NrcygpLCBhbmQgY2FsbHMgZjJmc190cnVuY2F0ZSgpIHRvIGZyZWUgYmxv
Y2tzIGJleW9uZAo+IGlfc2l6ZSBpZiB0aGUgd3JpdGUgZmFpbHMgb3IgaXMgc2hvcnQuIEhvd2V2
ZXIsIGJsb2NrcyBvZiBhbiBhdG9taWMgd3JpdGUKPiBhcmUgcmVzZXJ2ZWQgaW4gdGhlIENPVyBp
bm9kZSBpbiAtPndyaXRlX2JlZ2luKCksIHNvIHByZWFsbG9jYXRpbmcgYmxvY2tzCj4gaW4gdGhl
IG9yaWdpbmFsIGlub2RlIGlzIHVzZWxlc3MsIGFuZCBjYXVzZXMgdHdvIGJ1Z3M6Cj4KPiAxLiBJ
biBhdG9taWMgcmVwbGFjZSBtb2RlLCBpX3NpemUgb2YgdGhlIG9yaWdpbmFsIGlub2RlIGlzIHJl
c2V0IHRvIHplcm8sCj4gICAgc28gZjJmc190cnVuY2F0ZSgpIGFmdGVyIGEgZmFpbGVkIHdyaXRl
IGZyZWVzIGNvbW1pdHRlZCBkYXRhLCBldmVuIHcvCj4gICAgY29tbWl0ICJmMmZzOiBhdG9taWM6
IGZpeCB0byBrZWVwIGNvbW1pdHRlZCBkYXRhIG9mIGF0b21pYyBmaWxlIGluCj4gICAgZjJmc193
cml0ZV9mYWlsZWQoKSIsIGUuZy4gdy8gNEtCIGJsb2NrczoKPgo+ICAgIHdyaXRlIDUxMktCLCBm
c3luYyAgICAgICAgICAgICAgICAgICAgIGNvbW1pdHRlZCBibG9ja3MgMC4uMTI3Cj4gICAgZjJm
c19pb2Nfc3RhcnRfYXRvbWljX3dyaXRlKHRydW5jYXRlPXRydWUpCj4gICAgIG9yaWdpbmFsX2lf
c2l6ZSA9IDUxMktCLCBpX3NpemUgPSAwCj4gICAgcHdyaXRlKDAsIDEwMDAwMCkgICAgICAgICAg
ICAgICAgICAgICAgd3JpdHRlbiB0byBDT1cgaW5vZGUKPiAgICBwd3JpdGUoNjAwMDAwLCA4MTky
KQo+ICAgICBmMmZzX2ZpbGVfd3JpdGVfaXRlcgo+ICAgICAgZjJmc19wcmVhbGxvY2F0ZV9ibG9j
a3MgICAgICAgICAgICAgIHByZWFsbG9jYXRlZCA+IDAKPiAgICAgIGYyZnNfYnVmZmVyZWRfd3Jp
dGVfaXRlcgo+ICAgICAgIGYyZnNfd3JpdGVfYmVnaW4gICAgICAgICAgICAgICAgICAgIC1FTk9N
RU0gKEZBVUxUX1BBR0VfR0VUKQo+ICAgICAgICBmMmZzX3dyaXRlX2ZhaWxlZCAgICAgICAgICAg
ICAgICAgIGtlZXBzIGNvbW1pdHRlZCBkYXRhCj4gICAgICBmMmZzX3RydW5jYXRlKGlub2RlKQo+
ICAgICAgIGYyZnNfdHJ1bmNhdGVfYmxvY2tzKGlub2RlLCAxMDAwMDApIGZyZWVzIGNvbW1pdHRl
ZCBibG9ja3MgMjUuLjEyNwo+ICAgIGYyZnNfaW9jX2Fib3J0X2F0b21pY193cml0ZQo+ICAgICBp
X3NpemUgPSBvcmlnaW5hbF9pX3NpemUgKDUxMktCKQo+Cj4gICAgQWZ0ZXIgdGhlIGFib3J0LCAx
MDMgb2YgMTI4IGJsb2NrcyBvZiB0aGUgb3JpZ2luYWwgZmlsZSBhcmUgemVyb2VzLgo+Cj4gMi4g
SW4gbm9uLXJlcGxhY2UgbW9kZSwgYmxvY2tzIHByZWFsbG9jYXRlZCBieSBhIHdyaXRlIGJleW9u
ZCBFT0YgYXJlIGxlZnQKPiAgICBpbiB0aGUgb3JpZ2luYWwgaW5vZGUgYWZ0ZXIgdGhlIGF0b21p
YyB3cml0ZSBpcyBhYm9ydGVkOgo+Cj4gICAgd3JpdGUgNjRLQiwgZnN5bmMKPiAgICBpb2N0bChG
MkZTX0lPQ19TVEFSVF9BVE9NSUNfV1JJVEUpCj4gICAgcHdyaXRlKDY1NTM2LCAzMjc2OCkKPiAg
ICBpb2N0bChGMkZTX0lPQ19BQk9SVF9BVE9NSUNfV1JJVEUpCj4KPiAgICBzdF9ibG9ja3Mgb2Yg
dGhlIGZpbGUgZ3Jvd3MgZnJvbSAxMjggdG8gMTkyLCB3LyA0S0Igb3IgMTZLQiBibG9ja3MuCj4K
PiBGaXggaXQgYnkgc2tpcHBpbmcgZjJmc19wcmVhbGxvY2F0ZV9ibG9ja3MoKSBmb3IgYXRvbWlj
IGZpbGVzLCB0aGVuIHRoZQo+IG9yaWdpbmFsIGRhdGEgaXMgaW50YWN0IGluIDEuLCBhbmQgc3Rf
YmxvY2tzIHN0YXlzIDEyOCBpbiAyLgo+Cj4gRml4ZXM6IDNkYjFkZTBlNTgyYyAoImYyZnM6IGNo
YW5nZSB0aGUgY3VycmVudCBhdG9taWMgd3JpdGUgd2F5IikKPiBGaXhlczogNDFlOGY4NWE3NWZj
ICgiZjJmczogaW50cm9kdWNlIEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFIikKPiBDYzog
c3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IENjOiBEYWVobyBKZW9uZyA8ZGFlaG9qZW9uZ0Bnb29n
bGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPiAtLS0K
PiAgZnMvZjJmcy9maWxlLmMgfCA0ICsrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9u
cygrKQo+Cj4gZGlmZiAtLWdpdCBhL2ZzL2YyZnMvZmlsZS5jIGIvZnMvZjJmcy9maWxlLmMKPiBp
bmRleCAxMGMxOTgxMTdmNTcuLjVhZDc3MmE0MWY5YiAxMDA2NDQKPiAtLS0gYS9mcy9mMmZzL2Zp
bGUuYwo+ICsrKyBiL2ZzL2YyZnMvZmlsZS5jCj4gQEAgLTU3NDcsNiArNTc0NywxMCBAQCBzdGF0
aWMgaW50IGYyZnNfcHJlYWxsb2NhdGVfYmxvY2tzKHN0cnVjdCBraW9jYiAqaW9jYiwgc3RydWN0
IGlvdl9pdGVyICppdGVyLAo+ICAgICAgICAgaW50IGZsYWc7Cj4gICAgICAgICBpbnQgcmV0Owo+
Cj4gKyAgICAgICAvKiBhdG9taWMgd3JpdGUgcmVzZXJ2ZXMgYmxvY2tzIGluIENPVyBpbm9kZSBp
biAtPndyaXRlX2JlZ2luKCkgKi8KPiArICAgICAgIGlmIChmMmZzX2lzX2F0b21pY19maWxlKGlu
b2RlKSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4gKwo+ICAgICAgICAgLyogSWYgaXQg
d2lsbCBiZSBhbiBvdXQtb2YtcGxhY2UgZGlyZWN0IHdyaXRlLCBkb24ndCBib3RoZXIuICovCj4g
ICAgICAgICBpZiAoZGlvICYmIGYyZnNfbGZzX21vZGUoc2JpKSkKPiAgICAgICAgICAgICAgICAg
cmV0dXJuIDA7Cj4gLS0KPiAyLjQ5LjAKPgo+CgpSZXZpZXdlZC1ieTogRGFlaG8gSmVvbmcgPGRh
ZWhvamVvbmdAZ29vZ2xlLmNvbT4KClRoYW5rcywKCj4KPiBfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwo+IExpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0
Cj4gTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKPiBodHRwczovL2xpc3Rz
LnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVsCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZl
bCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0
cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZl
bAo=
