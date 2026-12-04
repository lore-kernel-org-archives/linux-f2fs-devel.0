Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53054606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KMJnIaRR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L9WLjLEM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mALEDOmK;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVV4MSEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=/j92amKk6FF47SU5Q2ZKVCZZVtKr3RQA09YeWljxmvY=; b=KMJnIaRRMTTlsq6ofSNtzKBLEm
	+LGPXBObYsA99cNZgOdRkp6HA+hxEkIh6c8bScO9uieJAwwBZTW+5TsX3tcC2yNw4/tsEaZVdwj6+
	C5VNtOXEBF2qyWRWP8I6IJK1/CiYscbEm7OgokXRvsLsRLtacpXSulgzxfPOViUutEoI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZYel-000000007fi-0KqI;
	Fri, 04 Dec 2026 19:09:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xZYec-000000007fY-3LPE
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 19:09:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=; b=L9WLjLEMr+o5mocWEXJc9tNQgt
 AdcpyqmzcaaeOBgVJR4rh+Vh1w8XgNexJU56/9KKfzXYC7DRoAAF8uV/mybbJVx9VJT7QskLaTtZv
 iaxceAmssmcd4ofNTKRvKLOaOHn6lLhpGSoQRhTQU0M6HYfjQ6LL9vd9yrYKInHTEFGE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=; b=mALEDOmKyKOpf6bREIG0RHrs/R
 D7EWVo2JTptWJZtO5uGcXE/93ipVeDakXQO8vrIAwSVtK/pnZxaRDJd+aHIIp9vcs/klCzCWwjMkS
 LyCUbxyiQLRqsQaPccRKSh890f+HTGutxitFl5/7xgMcFfmRC5dZsIqOPajNBbDx3awE=;
Received: from mail-lj1-f182.google.com ([209.85.208.182])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZYeb-000000002E1-0qL7
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 19:09:10 +0000
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3ae85add4dcso8303851fa.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 11:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411342; cv=none;
 d=google.com; s=arc-20260327;
 b=OGxIkMmCKYCRbzjFFBkO3Q9u5X31D92ztpE+4uCkGvair/wh9TvaQHvs+c3A2VOwnu
 jqDVqh0E7XrtdWFl2JXgbcn2/DmV39uG9juzsV1/87Y71C/b8+WpBLLuUWcNFHhZsIdf
 S8GHFuuzT0WUYD/UT6/eu4uJgt4F9KrvkOJ0LFkFnEHPTbxdSk21DZoZWAm/ixtaB5gA
 vQL+ku+mLIRkxgju8VTrolKz3AndwvBT8anrmnzHoXftrrhJ1uvdaectzbp2o/5u8C88
 U4ouMjgvSdc1+9toy9yfXblaj2qdVUwLfMwH/Z4oyH07NS5TOC7o/yIL5KFLbo+a/C2A
 TQyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
 fh=fIsfEzkPllkI2bICaeY8h/l9n61NdDjyQCWR6BsK1/E=;
 b=QpgtRuVfpwNtyxxoJAhKi2XBFQBDXciGBl5NCfGMUVvoeIB8jlWC9gXDTS1djyy3rA
 o5TCGNKpoTTx0o8N1Vg0qxoA6P1FKiKlTAvnKayZC2hN5kumNi0K61uszdec7GiBaQZn
 x0OwgcPHA9BdxNhuL8SXLN41aog1bC3ondFXhJO9k7kaiAtLCwnSFrp5PIux5vThFNtt
 P7ijLanVj4Oe6lO85GkORLf0/YfDBgHso/2fvt9osYfb0zSpXE2ddeXv+SrqTzFfRTj7
 GJ68ujqW28s/u3ZLsFQTwlgEvduOHEdGypMJ7PqiuObkfb1Psr0D2O37SIwAe1KG/Lr0
 jG1Q==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796411342; x=1797016142; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
 b=cVV4MSEazg16sJteqC2IRU7+Zxs7iUoOD6xnAMnMT2zNywBDwZSd8VF03WMkCFL5zS
 y2IU0biGga3rPk70+ojVIjNb7tgb+o1kZuXFfNIFKGlZf/A2bZdlp8nZCv4uVLNxs8Xz
 wjW07fdpWRlKCXKIWMrqqJKlg4UrJHk+ZUrkwSMARXHkTnBtej0qoGyA4/E327k6bUCu
 S4zPHEF3NllC8tJ331YOF8IlK1eu0mkQ9KqzTL0vIsEluIuqWwsexhxOxNXCh2E84CNp
 +sJ/7M/Yd0wpkJAbDIYKZpQ8IodoDQDUQL6iVuwIdvQtvw1YPwdTo483Za6836eQ4ltL
 iePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796411342; x=1797016142;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
 b=DzzBnTHsI6b75VUcPEMoa3EZvvK9v0mK5MuQ9KpfHXQeW8bbYwSYdtsBjg+KmB7meV
 dVjDmTUkPEDP01EI+lPg6C3uUCabr4B9iHWgHnRhlA5TSPLMLqF1eSNVok/egH+H+4zZ
 Vd47/e8NqY4dQmG1f7fKDe51TzCLUaKkDdZlFbSfsobusCWlXq082FQt8bQ157wwERHY
 abrN3jIYbY6oJ9DlQzg9PC58g9PZTfJQ51lgQB/yZXpSpJ4on8Z3vNhH7hNmxZ/saZ6T
 7jgm+C903FTQcHxOvx7I3U7L/fjl6bP6WDA0VACMS4Q4X8l7yjAZ5kYOCRe79DrYoQ09
 JY/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFHWHZPaHxMBU5uoXA4eoY73CGs98u0YAeeV1rCmQALLKagsh4t+eD9xNO2W50HQwYDVN3FodlQ28AQxDrfO5hD@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8CujSrwEQr9TX+nznN0UBKJx+9tXGTF4UOcDF7wTrnDjPpdb2B
 Hg45x5bcHJu1z/juxh62p5zlM2sWKREm1pcCT5+p7h+h+4mUhGw3JTru4+6XkOn3qHnijxw7THI
 8iiT7fzY0d04827FMU4Tp6ApKzxJGyMA=
X-Gm-Gg: AZFdTZfxFzGrneyF3V8nmhC2CLV4LZMKkK25c9EJBe9JjvUbpPRR06bEwY6yiHt6JNv
 dfEehtffrwJeYZcqa0ZmGUgBVDL7gOy/SA0krCYhszXY0IRu7I2slYIGEiSZj0DtMZoIxsx9wiB
 H2XW6fLtz96h+VKPD9PNtKHejx6D9Vo0BFNMq4B9S2+EHfUJvzpu3OtSaKUGxZ3yzGKUS8Lwcsp
 /+aLgztevSLXWQrmMp4CBFpqbnZU5nn93aat1EyVMDNM/FBZKvuUhXzI2OBdAzDb3hNnY/35AvF
 kbWhGZ+jxNBjRBvdMRVmCpr0QhAfQL6hHlDeWNGTlTmtIITz/Z/oCe6mM58umLBkzjUW+H3vr2V
 6k1HaTu+bPB515G/MjTux5cK6onlkD0ZBW3lnYDfJcIUwmz9D/1TVqCHkY9gcZRRnyRFPkzUu1K
 AZ2/JgqOMiDxVQh4nEtufoqYMS
X-Received: by 2002:a05:651c:3250:b0:3af:bc00:9c55 with SMTP id
 38308e7fff4ca-3b00443fd87mr7678991fa.4.1796411342230; Fri, 04 Dec 2026
 11:09:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179633219729.4059748.16018104700458170834@skku.edu>
In-Reply-To: <179633219729.4059748.16018104700458170834@skku.edu>
From: Daeho Jeong <daeho43@gmail.com>
Date: Fri, 4 Dec 2026 11:08:49 -0800
X-Gm-Features: Aa3M54pv0AwINqKzaIp8TUEFu_-2soibTQVC6v6TGL5OvwYDg1Kg-c7oO1GUllA
Message-ID: <CACOAw_yDvb3QdEqRp=HHAQhEnVcctwtYRFzmteFk5ahKq2XL3w@mail.gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZYeb-000000002E1-0qL7
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: migrate all curseg types when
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
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Daeho Jeong <daehojeong@google.com>,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA5OjA44oCvUE0gS3l1d29uIENobyA8a3l1d29uLmNob0Bz
a2t1LmVkdT4gd3JvdGU6Cj4KPiBGMkZTX0lPQ19SRVNFUlZFX0RFVl9BTElBUyBtb3ZlcyBwZXJz
aXN0ZW50IGN1cnJlbnQgc2VnbWVudHMgb3V0IG9mIHRoZQo+IHRhcmdldCByYW5nZSBiZWZvcmUg
Z2FyYmFnZS1jb2xsZWN0aW5nIGFuZCByZXNlcnZpbmcgaXQsIGJ1dCBsZWF2ZXMgdGhlCj4gQVRH
QyBjdXJyZW50IHNlZ21lbnQgaW4gcGxhY2UuCj4KPiBmMmZzX2djX3JhbmdlKCkgc2tpcHMgYSBz
ZWN0aW9uIGNvbnRhaW5pbmcgYSBjdXJyZW50IHNlZ21lbnQuICBWYWxpZAo+IGJsb2NrcyBpbiB0
aGUgQVRHQyBjdXJyZW50IHNlZ21lbnQgY2FuIHRoZXJlZm9yZSByZW1haW4gaW4gdGhlIGFsaWFz
Cj4gcmFuZ2UuICBmMmZzX3Jlc2VydmVfZGV2aWNlX2FsaWFzKCkgdGhlbiBhZGRzIHRoZSB3aG9s
ZSByYW5nZSB0byB0aGUgU0lULAo+IGFuZCB1cGRhdGVfc2l0X2VudHJ5KCkgc2VlcyBtb3JlIHZh
bGlkIGJsb2NrcyB0aGFuIHRoZSBzZWdtZW50IGNhbiBob2xkLgo+IFRoaXMgdHJpZ2dlcnMgZjJm
c19idWdfb24oKSBmcm9tIHRoZSByZXNlcnZlIGlvY3RsIGl0c2VsZi4KPgo+IE1vdmUgZXZlcnkg
Y3VycmVudCBzZWdtZW50IHR5cGUgb3V0IG9mIHRoZSB0YXJnZXQgcmFuZ2Ugc28gcmFuZ2UgR0Mg
Y2FuCj4gZXZhY3VhdGUgaXQgYmVmb3JlIHJlc2VydmF0aW9uLgo+Cj4gRml4ZXM6IGVhZTNmYWYy
MTBiZCAoImYyZnM6IHN1cHBvcnQgZHluYW1pYyByZXNlcnZlL3JlbGVhc2UgZm9yIGRldmljZSBh
bGlhc2luZyIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBL
eXV3b24gQ2hvIDxreXV3b24uY2hvQHNra3UuZWR1Pgo+IC0tLQo+IENoYW5nZXMgaW4gdjI6Cj4g
LSBEZXNjcmliZSB3aHkgdGhlIHJlc2VydmUgaW9jdGwgaXRzZWxmIHRyaWdnZXJzIHRoZSBTSVQg
YXNzZXJ0aW9uLCBhcwo+ICAgZXhwbGFpbmVkIGJ5IERhZWhvIEplb25nLgo+IC0gQWRkIENjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnIGFuZCByZWJhc2Ugb250byBmMmZzIGRldi10ZXN0Lgo+Cj4g
TGluayB0byB2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzE3OTYyMTQxOTMwNi4yNjY1
MTE2Ljk3ODE4ODg2MjQyNjQ4NjM4MzlAc2trdS5lZHUvCj4KPiBUaGUgaXNzdWUgd2FzIGZvdW5k
IGJ5IGFuIExMTS1ndWlkZWQgdGVzdCBnZW5lcmF0b3IgdGhhdCB3ZSBhcmUKPiBkZXZlbG9waW5n
IGFzIGEgcmVzZWFyY2ggcHJvdG90eXBlLgo+Cj4gQSByZXByb2R1Y2VyIGlzIGF2YWlsYWJsZSBv
biByZXF1ZXN0Lgo+Cj4gIGZzL2YyZnMvZmlsZS5jIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9mcy9mMmZzL2Zp
bGUuYyBiL2ZzL2YyZnMvZmlsZS5jCj4gaW5kZXggZGRmNzFlZDZlNDFlLi5jZTViNDY1ZjA2NDAg
MTAwNjQ0Cj4gLS0tIGEvZnMvZjJmcy9maWxlLmMKPiArKysgYi9mcy9mMmZzL2ZpbGUuYwo+IEBA
IC00MTM3LDcgKzQxMzcsNyBAQCBzdGF0aWMgaW50IGYyZnNfaW9jX3Jlc2VydmVfZGV2X2FsaWFz
KHN0cnVjdCBmaWxlICpmaWxwKQo+ICAgICAgICAgfQo+Cj4gICAgICAgICAvKiBNb3ZlIG91dCBj
dXJzZWdzIGZyb20gdGhlIHRhcmdldCByYW5nZSAqLwo+IC0gICAgICAgZm9yICh0eXBlID0gQ1VS
U0VHX0hPVF9EQVRBOyB0eXBlIDwgTlJfQ1VSU0VHX1BFUlNJU1RfVFlQRTsgdHlwZSsrKSB7Cj4g
KyAgICAgICBmb3IgKHR5cGUgPSBDVVJTRUdfSE9UX0RBVEE7IHR5cGUgPCBOUl9DVVJTRUdfVFlQ
RTsgdHlwZSsrKSB7Cj4gICAgICAgICAgICAgICAgIGVyciA9IGYyZnNfYWxsb2NhdGVfc2VnbWVu
dF9mb3JfcmVzaXplKHNiaSwgdHlwZSwgc3RhcnQsIGVuZCk7Cj4gICAgICAgICAgICAgICAgIGlm
IChlcnIpIHsKPiAgICAgICAgICAgICAgICAgICAgICAgICBmMmZzX3VubG9ja19vcChzYmksICZs
Yyk7Cj4gLS0KPiAyLjQzLjAKCgpIaSBLeXV3b24sCgpUaGFua3MsIHRoZSBjb21taXQgbWVzc2Fn
ZSBsb29rcyBnb29kIG5vdy4KClNvcnJ5IGZvciB0aGUgY2h1cm4sIGJ1dCBkZXYtdGVzdCB3YXMg
dXBkYXRlZCBhZnRlciBteSBsYXN0IG1haWwuIFRoZQpwYXRjaCB3aGljaCBtb3ZlZCB0aGlzIGxv
b3AgdW5kZXIgZjJmc19sb2NrX29wKCkgd2FzIHJlcGxhY2VkIGJ5ICJmMmZzOgpjb3ZlciB0aGUg
Y2hlY2twb2ludCBvZiBkZXZpY2UgYWxpYXNpbmcgaW9jdGxzIHdpdGggZ2NfbG9jayIsIHNvIHRo
ZSBsb29wCmlzIGJhY2sgd2hlcmUgaXQgd2FzIGluIHYxLCBhbmQgdGhpcyBodW5rIGRvZXNuJ3Qg
YXBwbHkgdG8gdGhlIGN1cnJlbnQKZGV2LXRlc3QgKDAyOWIxNGZmMjJmMikuIENvdWxkIHlvdSBy
ZWJhc2UgaXQgb25jZSBtb3JlPwoKV2l0aCB0aGF0LCBmZWVsIGZyZWUgdG8gYWRkOgoKUmV2aWV3
ZWQtYnk6IERhZWhvIEplb25nIDxkYWVob2plb25nQGdvb2dsZS5jb20+CgpUaGFua3MsCgo+CgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJm
cy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5u
ZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJm
cy1kZXZlbAo=
