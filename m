Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D861606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IGxyGsxp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aAntLw9Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dydda0t2;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pc+9IWHK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=A6VjfD0N+PS2wGpl5pa28Kx4nXq4Ve6mw6xMPI+O1d4=; b=IGxyGsxphvOfH4MSvuJ635JvzT
	XJEcKRbtKBzpeG3C9ELmFCFEvKF1aLxYlOeV6ggU3XcPOTQ1afxIsLXrCJ8RP6LOx6cpJtON97S7f
	XnqklTwuTjlXJlEKF93UfgYkKq7zNNpfU0YZ0fqRSGPqXYjBd2ilXU7siQqRlhd+q3o8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xap3v-000000002xQ-3YMH;
	Tue, 08 Dec 2026 06:52:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jsjlee1020@gmail.com>) id 1xap3t-000000002x7-48iU
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 06:52:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=; b=aAntLw9YcWMlCGTzo0vz36wCJZ
 q+tvEjq4EFhMeKJH1KXiyPudDPqRqeqh+/GodRGHlD6337JkdzHR7ScESKBmGen7t6jvMssR6lbJk
 /JvPuSSfasFRT3G5Ctu3kUHnAG7oFsGrsVN60ZFyD/qkFTGk9n08vKI/feOSIA0mJ2yI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=; b=dydda0t2IXVe74zSWLM0x7yekp
 qpMbYYpaqKQGxA3yUbdey5nAh/aJa+nSKirUT816vwqft+VrGV3FOgwebLJBcQHBQ0/yWTqH1qMMx
 wUrnDu4wzpBQtroLqGdJYIGiKgLq1dc/s+23N23JI9lEWk+O6gTwCOVLt2LS7zlbC3T0=;
Received: from mail-yw1-f181.google.com ([209.85.128.181])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xap3s-000000004Y8-1xKN
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 06:52:29 +0000
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b595601695so36990987b3.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 22:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796712742; cv=none;
 d=google.com; s=arc-20260327;
 b=i7ALdGu0JDKVgw6RGrDVeK8RWaildnaqm4iczujarxZQ5DZci2dkvLTmdsiMQXTYly
 S61zRr3WSjCA65/+ypuCLzL4Y7ufs1iEp/2ISk1B+5dYut5KbVF0WShkI946736QwMjN
 57c3wv7osXTPteTKs+2lefEeghXu8nEpP9Mq0e288NjkYz7kz3cgFwki+n3IbUbkwzoc
 yvpV2XWJYd4vJIzWeKSxi45QXjCxTtWjoNVSaLhHOvDlDoYIdjaFycAoBPH8C5Ia4pkq
 W1Zyxvt0MimngQb4K/5uaHaxv+Wc3aJm4ElSCYk81jsPikWqzSgKQtXAx6uyNhG+oLaL
 cn4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
 fh=Niin9j0E8Ll3UdqP2bvvWkPTrY5N0ubFRP8/l3a1kXA=;
 b=ZU/i7yipFGDbvOxmh13nBx2/LHBKiPsD/iPOiky8mKv5tys9OZR+xjaJyWh50Ikg0J
 tMsG3n5KLSIY4wgncO0OPdqlaMJD9p3OaNX++2Dbfy+MYvp658Qz2C0DJFBBphSBdQUU
 3lDN8v1fHnCllFNBq8q/UMBCtKuLb/6GGtiZkwZCMnwC3fBlZtfF4nFAoC7j7saXFega
 X2NSyyvWFlF+3mKlBtJorkJKbEQdiQIoF9Hax2FJah9lm1hRiI/I+VeeayNZVuxT54qy
 90hQwsGnbRcWVnJsEdENNAVNta8fy8zQ0XK2hLudJxWQQphYXFMqZ5S0V9IvqFteLMmj
 eoHA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796712742; x=1797317542; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
 b=pc+9IWHKAugZWwp/jq9G2oJl3eiKv5aCZ/8u+wfp6z18madAexPZkU92dp9yf3yTe9
 TAPRs6Y6Q2V5cO3P8k63o/6oKLNdbUcPpralyhWwiKyro07GNSpTtzaAXms9xljardJU
 keR9CuA0w1ORfofWTqiETAD/lYkvfAQkDQLWj1rJYejYAdReasWATxBjMCK+xRxTPif9
 8LcvGQhLcfKXhLnikDBcEaxtdAG8g6XDlSQah5KCTI0IDC1znlP2gD6H4cLBnlt0UI88
 ZIjx/0o18YlYC8AKFe9RLqwGFz8piu3kix5eKmbQKIcCmnS+vEdbDFOOWhyojd2+oLEr
 W4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796712742; x=1797317542;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KBIgdOrxe+wYXLs5WslWeKvBo+//uOOoYm+UFUB/69U=;
 b=inY1QdaOPSfGCYE1qDLa13vtsBdnmmXf8hh1vG9sn5/O4xRg99xzgMNIboBN0jophF
 ETmrCWVoN5FGPChnYdOyHGTXbtR8wmtXMxt2Sq/akY0rDsvil/tfEMOgs4lw+uwvQg4X
 gCpodsXpMB3sP8FmW+d3kqdBFJafnjVDXzhNpmMeIbQKKvq1JapNf4EJPDs4Eg0liara
 uw3vgJ+FcoVMM6zCn6VzddxE4DRE65XoD7/pPVoDQIsJ1PgR8obE9x4u2chxfJxubOYJ
 i1EXGXqHUx6iqGTXHZK2QfcoaR+gXxp5AKYJ6KCgEzjTci3S7K6zFQRimMFQCKnMkkkX
 p+6w==
X-Gm-Message-State: AB4q+uGtEQ1FwCFBEO650hevKzkNX5b0LzQ0TeIm4DrkXxNHaphoqjIV
 aqdMs1at4vWHlemqX4Rq0n++myKKKbz2u6Kp1Njj5bZGcU6tFPa0Tm6rI/y/uerHT3CAfKjZ9NX
 X/46jcy1XgBSJfmLktnYPz9zUb0QdzSY=
X-Gm-Gg: AZFdTZcDznBgIUOG/YOItpHqfJW0JP6eM2qhshSUdsH80mfuHvEp6Gr3tq593qAXtcW
 8vP74jvo3jT5AHBATfiFAl9NraTcbYGo7xE1K0MUdzU1n3cmrzgQ8pyCU58O736HZEYH/V8BLQ/
 Xy9Umj4FSU6qrTvUNUzJo6NmzpHAX6QxOLybcMi051r0U0V7jZgH+ZvKoRey0TtSpp0dY9elcqH
 9CIG24Y3kCrTCF5iK062e8awcE5Cki6+zMi5KyZHI3fD1QP2JBAKLtnFob6QErvKYjkYUoYeFln
 ojW8ZoV+ENBsVoUWZ5Cl5iKlllfH9Bcu3lqU317x8sLcfV9PvPQnWll0WyAdLjixj7zCeiV11ZD
 BbLa8IBQny/PpNqq0pJaE7N+icSHFesMYUZdF2g==
X-Received: by 2002:a05:690e:4846:b0:67c:a46:f448 with SMTP id
 956f58d0204a3-67f6ec8929bmr2425991d50.72.1796712742477; Mon, 07 Dec 2026
 22:52:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
From: Seongjae Jeong <jsjlee1020@gmail.com>
Date: Tue, 8 Dec 2026 15:52:12 +0900
X-Gm-Features: Aa3M54oHSOiTBhGBXcWgb5H5rcZfT-gUFD7VC0Z9gP3reU1r8p0y9KkBWByqKU4
Message-ID: <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xap3s-000000004Y8-1xKN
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

R2VudGxlIHBpbmcgb24gdGhpcyBwYXRjaC4KClRoYW5rcywKU2VvbmdqYWUKCjIwMjbrhYQgMTDs
m5QgMTLsnbwgKOyblCkg7Jik7ZuEIDY6NTIsIFNlb25namFlIEplb25nIDxqc2psZWUxMDIwQGdt
YWlsLmNvbT7ri5jsnbQg7J6R7ISxOgo+Cj4gYWRkX2Jpb19lbnRyeSgpIGFkZHMgYW4gSVBVIGJp
byB0byBiaW9fbGlzdCBhbmQgdGFrZXMgYW4gYWRkaXRpb25hbAo+IHJlZmVyZW5jZS4gSG93ZXZl
ciwgdGhlIGRyb3BfYmlvIHBhdGggaW4gZjJmc19pbnBsYWNlX3dyaXRlX2RhdGEoKQo+IG9ubHkg
Y2FsbHMgYmlvX2VuZGlvKCkgYW5kIGNsZWFycyAqKGZpby0+YmlvKSwgd2l0aG91dCByZW1vdmlu
Zwo+IHRoZSBiaW9fZW50cnkgZnJvbSBiaW9fbGlzdCBvciByZWxlYXNpbmcgdGhlIGFkZGl0aW9u
YWwgcmVmZXJlbmNlLgo+Cj4gVGhpcyBsZWF2ZXMgYSBjb21wbGV0ZWQgYmlvIG9uIHRoZSBiaW9f
bGlzdCwgYWxsb3dpbmcgYSBsYXRlcgo+IHN1Ym1pc3Npb24gcGF0aCB0byBzdWJtaXQgaXQgYWdh
aW4uCj4KPiBBZGQgYSBoZWxwZXIgdG8gZGV0YWNoIHRoZSBiaW9fZW50cnkgZnJvbSBiaW9fbGlz
dCBhbmQgcmVsZWFzZSB0aGUKPiBjYWxsZXIncyByZWZlcmVuY2UgcmVnYXJkbGVzcyBvZiB3aGV0
aGVyIHRoZSBlbnRyeSBpcyBmb3VuZC4KPiBDYWxsIHRoaXMgaGVscGVyIGluIHRoZSBkcm9wX2Jp
byBwYXRoIGFuZCBjYWxsIGJpb19lbmRpbygpIG9ubHkgaWYKPiB0aGUgaGVscGVyIHN1Y2Nlc3Nm
dWxseSByZW1vdmVzIHRoZSBlbnRyeS4gSWYgYW5vdGhlciBwYXRoIGhhcyBhbHJlYWR5Cj4gcmVt
b3ZlZCB0aGUgZW50cnkgZm9yIHN1Ym1pc3Npb24sIGxlYXZlIGNvbXBsZXRpb24gdG8gdGhhdCBw
YXRoLgo+Cj4gRml4ZXM6IDk1NTc3Mjc4NzY2NyAoImYyZnM6IGRyb3AgaW5wbGFjZSBJTyBpZiBm
cyBzdGF0dXMgaXMgYWJub3JtYWwiKQo+IFNpZ25lZC1vZmYtYnk6IFNlb25namFlIEplb25nIDxq
c2psZWUxMDIwQGdtYWlsLmNvbT4KPiAtLS0KPiAgZnMvZjJmcy9kYXRhLmMgICAgfCA0MSArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBmcy9mMmZzL2YyZnMuaCAg
ICB8ICAxICsKPiAgZnMvZjJmcy9zZWdtZW50LmMgfCAgNiArKysrLS0KPiAgMyBmaWxlcyBjaGFu
Z2VkLCA0NiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2Zz
L2YyZnMvZGF0YS5jIGIvZnMvZjJmcy9kYXRhLmMKPiBpbmRleCA2ZDRiYTVlNzc5MDYuLmNhOGZj
ZTVhZDc3OCAxMDA2NDQKPiAtLS0gYS9mcy9mMmZzL2RhdGEuYwo+ICsrKyBiL2ZzL2YyZnMvZGF0
YS5jCj4gQEAgLTk4OSw2ICs5ODksNDcgQEAgc3RhdGljIGludCBhZGRfaXB1X3BhZ2Uoc3RydWN0
IGYyZnNfaW9faW5mbyAqZmlvLCBzdHJ1Y3QgYmlvICoqYmlvLAo+ICAgICAgICAgcmV0dXJuIHJl
dDsKPiAgfQo+Cj4gK2Jvb2wgZjJmc19kZXRhY2hfYmlvX2VudHJ5KHN0cnVjdCBmMmZzX3NiX2lu
Zm8gKnNiaSwgc3RydWN0IGJpbyAqYmlvKQo+ICt7Cj4gKyAgICAgICBlbnVtIHRlbXBfdHlwZSB0
ZW1wOwo+ICsgICAgICAgYm9vbCBmb3VuZCA9IGZhbHNlOwo+ICsKPiArICAgICAgIGZvciAodGVt
cCA9IEhPVDsgdGVtcCA8IE5SX1RFTVBfVFlQRSAmJiAhZm91bmQ7IHRlbXArKykgewo+ICsgICAg
ICAgICAgICAgICBzdHJ1Y3QgZjJmc19iaW9faW5mbyAqaW8gPSBzYmktPndyaXRlX2lvW0RBVEFd
ICsgdGVtcDsKPiArICAgICAgICAgICAgICAgc3RydWN0IGxpc3RfaGVhZCAqaGVhZCA9ICZpby0+
YmlvX2xpc3Q7Cj4gKyAgICAgICAgICAgICAgIHN0cnVjdCBiaW9fZW50cnkgKmJlOwo+ICsKPiAr
ICAgICAgICAgICAgICAgaWYgKGxpc3RfZW1wdHkoaGVhZCkpCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgY29udGludWU7Cj4gKwo+ICsgICAgICAgICAgICAgICBmMmZzX2Rvd25fcmVhZCgmaW8t
PmJpb19saXN0X2xvY2spOwo+ICsgICAgICAgICAgICAgICBsaXN0X2Zvcl9lYWNoX2VudHJ5KGJl
LCBoZWFkLCBsaXN0KSB7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgZm91bmQgPSAoYmlvID09
IGJlLT5iaW8pOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGlmIChmb3VuZCkKPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGJyZWFrOwo+ICsgICAgICAgICAgICAgICB9Cj4gKyAg
ICAgICAgICAgICAgIGYyZnNfdXBfcmVhZCgmaW8tPmJpb19saXN0X2xvY2spOwo+ICsKPiArICAg
ICAgICAgICAgICAgaWYgKCFmb3VuZCkKPiArICAgICAgICAgICAgICAgICAgICAgICBjb250aW51
ZTsKPiArCj4gKyAgICAgICAgICAgICAgIGZvdW5kID0gZmFsc2U7Cj4gKwo+ICsgICAgICAgICAg
ICAgICBmMmZzX2Rvd25fd3JpdGUoJmlvLT5iaW9fbGlzdF9sb2NrKTsKPiArICAgICAgICAgICAg
ICAgbGlzdF9mb3JfZWFjaF9lbnRyeShiZSwgaGVhZCwgbGlzdCkgewo+ICsgICAgICAgICAgICAg
ICAgICAgICAgIGZvdW5kID0gKGJpbyA9PSBiZS0+YmlvKTsKPiArICAgICAgICAgICAgICAgICAg
ICAgICBpZiAoZm91bmQpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRlbF9i
aW9fZW50cnkoYmUpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYnJlYWs7Cj4g
KyAgICAgICAgICAgICAgICAgICAgICAgfQo+ICsgICAgICAgICAgICAgICB9Cj4gKyAgICAgICAg
ICAgICAgIGYyZnNfdXBfd3JpdGUoJmlvLT5iaW9fbGlzdF9sb2NrKTsKPiArICAgICAgIH0KPiAr
Cj4gKyAgICAgICBiaW9fcHV0KGJpbyk7Cj4gKyAgICAgICByZXR1cm4gZm91bmQ7Cj4gK30KPiAr
Cj4gIHZvaWQgZjJmc19zdWJtaXRfbWVyZ2VkX2lwdV93cml0ZShzdHJ1Y3QgZjJmc19zYl9pbmZv
ICpzYmksCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBi
aW8gKipiaW8sIHN0cnVjdCBmb2xpbyAqZm9saW8pCj4gIHsKPiBkaWZmIC0tZ2l0IGEvZnMvZjJm
cy9mMmZzLmggYi9mcy9mMmZzL2YyZnMuaAo+IGluZGV4IDA4OWE2MmMwNTRlYS4uNjNkYTRjMmE5
NTUzIDEwMDY0NAo+IC0tLSBhL2ZzL2YyZnMvZjJmcy5oCj4gKysrIGIvZnMvZjJmcy9mMmZzLmgK
PiBAQCAtNDM1Nyw2ICs0MzU3LDcgQEAgdm9pZCBmMmZzX2Rlc3Ryb3lfYmlvc2V0KHZvaWQpOwo+
ICBib29sIGYyZnNfaXNfY3BfZ3VhcmFudGVlZChjb25zdCBzdHJ1Y3QgZm9saW8gKmZvbGlvKTsK
PiAgaW50IGYyZnNfaW5pdF9iaW9fZW50cnlfY2FjaGUodm9pZCk7Cj4gIHZvaWQgZjJmc19kZXN0
cm95X2Jpb19lbnRyeV9jYWNoZSh2b2lkKTsKPiArYm9vbCBmMmZzX2RldGFjaF9iaW9fZW50cnko
c3RydWN0IGYyZnNfc2JfaW5mbyAqc2JpLCBzdHJ1Y3QgYmlvICpiaW8pOwo+ICB2b2lkIGYyZnNf
c3VibWl0X3JlYWRfYmlvKHN0cnVjdCBmMmZzX3NiX2luZm8gKnNiaSwgc3RydWN0IGJpbyAqYmlv
LAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgZW51bSBwYWdlX3R5cGUgdHlwZSk7Cj4gIGlu
dCBmMmZzX2luaXRfd3JpdGVfbWVyZ2VfaW8oc3RydWN0IGYyZnNfc2JfaW5mbyAqc2JpKTsKPiBk
aWZmIC0tZ2l0IGEvZnMvZjJmcy9zZWdtZW50LmMgYi9mcy9mMmZzL3NlZ21lbnQuYwo+IGluZGV4
IDc5NGUwZDk5ZmM3Yy4uNmJkNjA3NDZkMTQwIDEwMDY0NAo+IC0tLSBhL2ZzL2YyZnMvc2VnbWVu
dC5jCj4gKysrIGIvZnMvZjJmcy9zZWdtZW50LmMKPiBAQCAtNDMwMCw4ICs0MzAwLDEwIEBAIGlu
dCBmMmZzX2lucGxhY2Vfd3JpdGVfZGF0YShzdHJ1Y3QgZjJmc19pb19pbmZvICpmaW8pCj4gICAg
ICAgICBpZiAoZmlvLT5iaW8gJiYgKihmaW8tPmJpbykpIHsKPiAgICAgICAgICAgICAgICAgc3Ry
dWN0IGJpbyAqYmlvID0gKihmaW8tPmJpbyk7Cj4KPiAtICAgICAgICAgICAgICAgYmlvLT5iaV9z
dGF0dXMgPSBCTEtfU1RTX0lPRVJSOwo+IC0gICAgICAgICAgICAgICBiaW9fZW5kaW8oYmlvKTsK
PiArICAgICAgICAgICAgICAgaWYgKGYyZnNfZGV0YWNoX2Jpb19lbnRyeShzYmksIGJpbykpIHsK
PiArICAgICAgICAgICAgICAgICAgICAgICBiaW8tPmJpX3N0YXR1cyA9IEJMS19TVFNfSU9FUlI7
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgYmlvX2VuZGlvKGJpbyk7Cj4gKyAgICAgICAgICAg
ICAgIH0KPiAgICAgICAgICAgICAgICAgKihmaW8tPmJpbykgPSBOVUxMOwo+ICAgICAgICAgfQo+
ICAgICAgICAgcmV0dXJuIGVycjsKPiAtLQo+IDIuNTMuMAo+CgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxp
c3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5z
b3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
