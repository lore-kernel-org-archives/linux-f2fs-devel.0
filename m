Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7941606A32C
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EV8j4j2Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gcpPOkek;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kqHKlVNH;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPJBHZEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=5KerXkeW1kOwoA+wjvM80vQArGjJyzD36hsoeL+DbQc=; b=EV8j4j2QD4i64FtTRILpLSKf+x
	ULkLlE3aBl6tn8g1gLeYiKXzWY3yue6+wuzIR4hpx4bILlBtc7yMRkYWCf3BvBKHMloiuyQmYq22v
	otVXhsEViXcsYi1VdJJyDePfslvKR3bwJ+tNK5hvSrrPwPgYoiiHuCqWssYWKXi8TCHk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZC0b-000000005rd-3qPz;
	Thu, 03 Dec 2026 18:58:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xZC0a-000000005rN-0KI7
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:58:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=; b=gcpPOkekW8YiYjZR3n4RfuplJo
 IbN2YFrS/9BQDzQqDeB/Fk5HCVVYbcRr830OFcILrhDum4+ZUT6kHHEdST6WMWg4CyAR6Triu26ey
 vvIgojkpepBlZrGHBZmAECCFwQJcODjjOdo4Es27e4Nq71CdoR6aXHWY/WFhDa0K24/o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=; b=kqHKlVNHuExjWVUX3/S1z6UZ8O
 lgc1JHOjCE/zrjMCXZZWadwMLbaTXuJfTyObr4T/OES2a4C/LN2ysVc9mjJJ3CnklnPXDmhiKTOLd
 V95qv7hk/Wp+vQJ4LS15AiGCxKP7MeSoGddTA//8xzVFDGbZRZvxAJ7dRAZnEXiepfoU=;
Received: from mail-lj1-f169.google.com ([209.85.208.169])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZC0Z-000000007oI-1TrR
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:58:19 +0000
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-3ae2fb3fe2fso1033481fa.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 10:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324293; cv=none;
 d=google.com; s=arc-20260327;
 b=daoacNoGR/8kbYhRjGbaXc9guc2XGodNSqQJ0a2ZY8jU5lKnlHlzKpf+7FC6nODKRz
 Vohv1X0/vNYArCX+8rPv68/QXiYk25v3NLBgM94vYR4xdcYcWopKrHJcxr6jZTIEqxZo
 VxxIi6uHa4VQwLDaHFX7zx5+br4GzKGbhksTWtOMw6s1r/6xxUC697cJUw/m9Jv+/3G7
 FzYry/mqJpdsRFAUQecEPtcYNIQB2W/QLlOxgAGsvB5GZ9w1VuBa2zcns2GcH2anLl2y
 d8zusm//Jk3YpJ6X0P0e29T1pvqepxizrSvIUHOcgMJX1+XkmvkT7SMOpFBBk9xZdYcV
 cmxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
 fh=w05XExsAXb1HncYt1CRiCd4NgGvhI53gGxNSx6HyGU4=;
 b=kNUEbJmwDrdeOxsFdhH0E1JxxWQFeDNjYnhmNAHFUGRCPaL7ygSX8/yZoCRUAP83z6
 hcPg1Ntu4xzlpuNWjw/jVKQxLegX2frYYNJLLhXo7XjfhN4NW8nMvSPbxpIPcG6Rhs58
 HE229BiLicoldlbESTvOVXdbw52IlXwP++thwXe0pxMe5RESEr8AqFbqD9HLgFfo2NpU
 wx8uPfOE1np/BQjKqFq5mpiC0xbh4BhdDl9h56nc/CjjEdzkmeSzyqRPWEDSC7wnNaSG
 Op9tkze7G8ceGYG+Q7iF1Izn+6ofA3dn3MZ5rCuq2/bGVfXoXVOmiCw74o8rYqH6l/7R
 /7fw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796324293; x=1796929093; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
 b=XPJBHZEVlOXTu26eJJYIndO6TVQJP5v4XsMxFYLUdqsOjwu5cw1SyhNsaeYa5gqZRX
 crhWtcitGleoAsRFQCbXAO24gQotXQEl1tflDZqS8sthnWVqj/OMJg5IegUZwpdGrNMY
 qiR+i9y7fgZ+Cjc2Xi8Lmutf7C53Q/WyHI5AgE4IMAFhoVkve0zaoG0OHkWjLtYG9mF1
 646LGy3HKjpc1pn7Y6nznYG+mBclpjk1iLXw0sqvencBTtTkFB1GwwQGCyyKC3kc2xRT
 XU9b1rmEqTSfAGpXC8bd6a7PrMHxDHdDPqM0TXH89QfcZ2jsIe5EMMiisWAqz6ef82P4
 vgsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796324293; x=1796929093;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
 b=QUIQdMpCvlOUlaOI9pFIFOaNwUy+fnC1AMF3ANDxunOOMNS3Mkj5QXBwBI5RKGPQ3d
 42/Q490js266YMfDwIQ9gAK3L4OYASXCqVXFed916eiglbVx4tJxFTB6UgwF3Xit24eF
 W+lTmkZfx4pwLONUOa1NaJLhZjvZT1Y84hXSghDk4MEvHwTuyPGyVllnv6dY/N5twUQP
 v9mfG8LEOd7dzCORMAzwsnUPNbD4MbIylWAxZCGlQcNpn0ycmA2DdDY82xsRoDX2P16R
 BRquojrGYqUcSZaMNX27gb2CJim1YTa+IOGVSNw2WggrN8WRul2iN4b4ZdoBbxrLoSp+
 cqKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2UOAJh7le5qiaugY1Hv/poUkcpuusgw7os7/RuuGwzb0Z+g3345LlYx0cqdC7r07lIrAPyxoQx0DwKxjbMWTJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8TDVgDONUv2yU0oaG4O9k+7BCZQfoIrYyza4gGvc8Nc5m1PrNd
 E1ZFlGAP1lBKAWfZy7Hsqh6J2o67ORI8Etaw9ogoL2TmF5+7MpyCTW47WwUbeCVntg7vCaGdxS0
 PcE8pOIlgmE/ADGV/PwU3vJoL5fEItUU=
X-Gm-Gg: AZFdTZfWArSGJy7FMC+ezgSO9yGcWBx5YZKSxdYJ3cOV/YpvAXMRd+WPOTgCwJd1/zA
 Y+dT25NU19qViTFVPvm4zVnUeRKvKPSG67WucWgw2NAz1ZA+R6Vpbtk1ZbYTALKOSTzeEjXbiCQ
 OyDy569OSkIOscNaColhohb+LN/Y/r+Ar+P89HL+u6Uvh8xEj52RkElN9/aSNonvGCOqXv4zXee
 tBEhYc8R2O3gR6uGodkwgN9q21EGSjKUEPXnU/YtWxzZQX77sC3Zn/VxX3lH17WW0WROp3w/x+6
 jcUvPTPYrNjGIs3y/5jrWE71aU7kNU7VBzrKij0hPw3DWflNWJmsdNOKazJ/3qWjESBE5Hutv2w
 TgNnVBt5eAxAk7jChy7cJCR1jKRqzAJxQ+G/5Aws1ti1J28Azx/Dg9z+FMEM0cgX0OGcXnRQcmz
 QOJNfNGLGPJpJoi6mUbSVAn3k=
X-Received: by 2002:a05:6512:2304:b0:5c1:4793:bf2e with SMTP id
 2adb3069b0e04-5c1bc80ecefmr14003631e87.44.1796324292259; Thu, 03 Dec 2026
 10:58:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179621419306.2665116.9781888624264863839@skku.edu>
In-Reply-To: <179621419306.2665116.9781888624264863839@skku.edu>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:57:59 -0800
X-Gm-Features: Aa3M54qFZJ_m9wOzYU2gG9ppTCccXHMmXKwZ72VVnNX98x6uhJJeeBhQLpmEonI
Message-ID: <CACOAw_xH4G30o5_cq3BJP04o4sPBHk6jagUZRY_TzL3LJxkfHw@mail.gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZC0Z-000000007oI-1TrR
Subject: Re: [f2fs-dev] [PATCH] f2fs: migrate all curseg types when
 reserving device alias
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, Daeho Jeong <daehojeong@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA4OjM54oCvQU0gS3l1d29uIENobyA8a3l1d29uLmNob0Bz
a2t1LmVkdT4gd3JvdGU6Cj4KPiBUaGUgZGV2aWNlLWFsaWFzIHJlc2VydmUgaW9jdGwgbW92ZXMg
cGVyc2lzdGVudCBjdXJyZW50IHNlZ21lbnRzIG91dCBvZgo+IHRoZSB0YXJnZXQgcmFuZ2UgYmVm
b3JlIHJlc2VydmluZyBpdCwgYnV0IGxlYXZlcyB0aGUgaW4tbWVtb3J5IEFUR0MKPiBjdXJyZW50
IHNlZ21lbnQgaW4gcGxhY2UuIEEgc3Vic2VxdWVudCBBVEdDIGFsbG9jYXRpb24gY2FuIHRoZW4g
Y29uc3VtZSBhCj4gYmxvY2sgdGhhdCB0aGUgaW9jdGwgaGFzIG1hcmtlZCByZXNlcnZlZCBhbmQg
Y29ycnVwdCB0aGUgU0lUIGFjY291bnRpbmcuCj4KPiBJdGVyYXRlIHRocm91Z2ggZXZlcnkgY3Vy
cmVudCBzZWdtZW50IHR5cGUsIGFzIGZyZWVfc2VnbWVudF9yYW5nZSgpIGRvZXMsCj4gc28gbm8g
YWN0aXZlIGFsbG9jYXRpb24gY3Vyc29yIHJlbWFpbnMgaW4gdGhlIHJlc2VydmVkIHJhbmdlLgo+
Cj4gRml4ZXM6IGVhZTNmYWYyMTBiZCAoImYyZnM6IHN1cHBvcnQgZHluYW1pYyByZXNlcnZlL3Jl
bGVhc2UgZm9yIGRldmljZSBhbGlhc2luZyIpCj4gU2lnbmVkLW9mZi1ieTogS3l1d29uIENobyA8
a3l1d29uLmNob0Bza2t1LmVkdT4KPiAtLS0KPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IGFuIExM
TS1ndWlkZWQgdGVzdCBnZW5lcmF0b3IgdGhhdCB3ZSBhcmUKPiBkZXZlbG9waW5nIGFzIGEgcmVz
ZWFyY2ggcHJvdG90eXBlLgo+Cj4gVGhlIHJlcHJvZHVjZXIgbW91bnRzIGEgdHdvLWRldmljZSBG
MkZTIGZpbGVzeXN0ZW0sIHBsYWNlcyB0aGUgQVRHQwo+IGN1cnJlbnQgc2VnbWVudCBvbiB0aGUg
c2Vjb25kYXJ5IGRldmljZSwgcmVzZXJ2ZXMgdGhhdCBkZXZpY2UgYXMgYW4gYWxpYXMsCj4gYW5k
IHRyaWdnZXJzIGFub3RoZXIgQVRHQyBhbGxvY2F0aW9uLiBUaGUgbW91bnQgYW5kIGRldmljZS1t
YW5hZ2VtZW50Cj4gaW9jdGxzIHJlcXVpcmUgcm9vdCBpbiB0aGUgaW5pdGlhbCBuYW1lc3BhY2Uu
Cj4KCkhpIEt5dXdvbiwKClRoYW5rcyBmb3IgdGhlIGZpeCwgdGhlIGNoYW5nZSBsb29rcyByaWdo
dCB0byBtZS4KClRoZSB0cmFjZSBiZWxvdyBpcyBmcm9tIHRoZSByZXNlcnZlIGlvY3RsIGl0c2Vs
Ziwgbm90IGZyb20gYSBzdWJzZXF1ZW50CkFUR0MgYWxsb2NhdGlvbiwgdGhvdWdoLiBmMmZzX2dj
X3JhbmdlKCkgc2tpcHMgdGhlIHNlY3Rpb24gb2YgYSBjdXJyZW50CnNlZ21lbnQsIHNvIHRoZSB2
YWxpZCBibG9ja3MgaW4gdGhlIHNlZ21lbnQgb2YgdGhlIEFUR0MgY3Vyc2VnIGFyZSBsZWZ0IGlu
CnRoZSByYW5nZSwgYW5kIGYyZnNfcmVzZXJ2ZV9kZXZpY2VfYWxpYXMoKSBhZGRzIHRoZSB3aG9s
ZSBzZWdtZW50IG9uIHRvcCBvZgp0aGVtLiBJdCBsb29rcyBsaWtlIHRoYXQgaXMgd2hhdCBoaXRz
IHRoZSBmMmZzX2J1Z19vbigpIG9uIG5ld192YmxvY2tzIGluCnVwZGF0ZV9zaXRfZW50cnkoKS4g
Q291bGQgeW91IGRlc2NyaWJlIGl0IHRoYXQgd2F5IGluIHRoZSBjb21taXQgbWVzc2FnZT8KClRo
aXMgY29tbWl0IHdlbnQgaW50byB2Ny4zLXJjMSwgc28gcGxlYXNlIGFkZCBDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZy4KClRoaXMgZG9lc24ndCBhcHBseSB0byBkZXYtdGVzdC4gUGxlYXNlIHJl
YmFzZSBpdCBvbnRvIGRldi10ZXN0LgoKVGhhbmtzLAoKPiBUaGUgZGVjb2RlZCB0cmFjZSBpczoK
Pgo+ICAgV0FSTklORzogZnMvZjJmcy9zZWdtZW50LmM6MjY2OSBhdCB1cGRhdGVfc2l0X2VudHJ5
Cj4gICB1cGRhdGVfc2l0X2VudHJ5IChmcy9mMmZzL3NlZ21lbnQuYzoyNjY5KQo+ICAgZjJmc19y
ZXNlcnZlX2RldmljZV9hbGlhcyAoZnMvZjJmcy9zZWdtZW50LmM6Mjc1OSkKPiAgIGYyZnNfaW9j
X3Jlc2VydmVfZGV2X2FsaWFzIChmcy9mMmZzL2ZpbGUuYzozODYxKQo+Cj4gV2l0aCB0aGlzIHBh
dGNoLCB0aGUgcmVwcm9kdWNlciBjb21wbGV0ZXMgd2l0aG91dCB0aGUgd2FybmluZyBvbgo+IGZl
NmZmOGQ1ZDY3NS4gVGhlIHBhdGNoIGFsc28gYnVpbGRzIG9uIHRoZSBjdXJyZW50IEYyRlMgdHJl
ZSBhdAo+IGI2MWEwMjkzMDRiYi4KPgo+ICBmcy9mMmZzL2ZpbGUuYyB8IDIgKy0KPiAgMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
ZnMvZjJmcy9maWxlLmMgYi9mcy9mMmZzL2ZpbGUuYwo+IGluZGV4IGM4MGRiYmU3NmY4Zi4uZWJm
ZTAxMGZlYzQzIDEwMDY0NAo+IC0tLSBhL2ZzL2YyZnMvZmlsZS5jCj4gKysrIGIvZnMvZjJmcy9m
aWxlLmMKPiBAQCAtNDExMSw3ICs0MTExLDcgQEAgc3RhdGljIGludCBmMmZzX2lvY19yZXNlcnZl
X2Rldl9hbGlhcyhzdHJ1Y3QgZmlsZSAqZmlscCkKPiAgICAgICAgIGYyZnNfcmVzZXRfZ2Nfdmlj
dGltX3Jlc291cmNlKHNiaSwgc3RhcnQsIGVuZCk7Cj4KPiAgICAgICAgIC8qIE1vdmUgb3V0IGN1
cnNlZ3MgZnJvbSB0aGUgdGFyZ2V0IHJhbmdlICovCj4gLSAgICAgICBmb3IgKHR5cGUgPSBDVVJT
RUdfSE9UX0RBVEE7IHR5cGUgPCBOUl9DVVJTRUdfUEVSU0lTVF9UWVBFOyB0eXBlKyspIHsKPiAr
ICAgICAgIGZvciAodHlwZSA9IENVUlNFR19IT1RfREFUQTsgdHlwZSA8IE5SX0NVUlNFR19UWVBF
OyB0eXBlKyspIHsKPiAgICAgICAgICAgICAgICAgZXJyID0gZjJmc19hbGxvY2F0ZV9zZWdtZW50
X2Zvcl9yZXNpemUoc2JpLCB0eXBlLCBzdGFydCwgZW5kKTsKPiAgICAgICAgICAgICAgICAgaWYg
KGVycikKPiAgICAgICAgICAgICAgICAgICAgICAgICBnb3RvIG91dF9nY191bmxvY2s7Cj4KPgo+
IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gTGludXgt
ZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKPiBMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZv
cmdlLm5ldAo+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xp
bnV4LWYyZnMtZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxp
c3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9s
aXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
