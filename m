Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBAC606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kcfd6bNY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h0IyliTk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iptrbsQc;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jquLgyRf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rC0MIVRLNoY6AzimzZBn6mi2zr8qowERoaoyo+KXjyE=; b=Kcfd6bNYpz39N7yqj9lOG2lA84
	rwXY1H8om3WqhKvN3IpfoLwG4kTOZrWXL+MVUkrWqmlSuOrVO0kygtb3C30XLTmR/yoIjZ0Oz/05L
	BfJzV10ZBiZGJTUIN2mTnaXghiw/3jrj87uOdxOOpHBN/AxJ4Bs2i3YGg5zNLn+Hk3MM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbhpy-000000004Sx-3qj7;
	Thu, 10 Dec 2026 17:21:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jaegeuk@kernel.org>) id 1xbhpx-000000004Sj-24Xe
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:21:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fvA4u034gWXONwNsuGK9Ldy4SJHlNxNfI2y6Uw+bl4U=; b=h0IyliTkIwELAgkMQqcbYlHu31
 a7LPPkxNSmA0gQKI3T/usWqeFSM6uTTMLpkOvRVua95VGmUzqha0IQP47otQXbb3v9K9XM4A6NQHx
 w63Q/D1pNN64gilVtMlImp7VXd2H+JFj4WOgBHUy1kF9/msxbNULufMoNXAy8AZJZhX4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fvA4u034gWXONwNsuGK9Ldy4SJHlNxNfI2y6Uw+bl4U=; b=iptrbsQcDt/0QzGzPli5TLdn3C
 n4++DowRiMyXw9foAQFochj0zg3fjnUE0I9whA7CukhV4shVLojTMWK1+oF04ty5n+jtpgWwJXeUI
 CUgdKqOK31flsVX5QuKqi03hfR+k0h9A58ImywHMgFsA/8UtOSH6TZR0Rfp/H+zEQWVU=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbhpv-000000008PO-3Y8g
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 311F960CCA
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 17:21:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53721F00936;
 Thu, 10 Dec 2026 17:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796923297;
 bh=fvA4u034gWXONwNsuGK9Ldy4SJHlNxNfI2y6Uw+bl4U=;
 h=From:To:Cc:Subject:Date;
 b=jquLgyRfIml+GF5EqyR1rjSUq+D6gMg3L8hPyyUT03kEUwb7mJj3dEJwRz1qXodDw
 7i1d2mvo4cuYs9OP1iWpXwm5+v5jRHjhx6NMroluohQKdkKFaYwJFk9CCsQVtm/EOa
 ckjL2Id5e4DIYUGSyF4si1a9+fXHEbkZmMkKoqZNnfyyi73GuZS7/ZCdgb+gCF8Adm
 WP5EcwvWfNR3508U7sE6PDpuUu/743xFcgpTjpECkZccz7h97GlW2ssrsqHrTbyde0
 gDmhcPhp9VvEoLpe4NXrB9g/FDdJC5DO1ThLZXtcceuB039XFK84fhW2fBNMeZS0l4
 6eo2gXJKxip6w==
To: linux-f2fs-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 17:21:36 +0000
Message-ID: <20261210172136.1317183-1-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbhpv-000000008PO-3Y8g
Subject: [f2fs-dev] [PATCH] fix build error on build (linux-mingw64-gcc)
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jaegeuk Kim via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bW91bnQuYzogSW4gZnVuY3Rpb24g4oCYZjJmc19lYXJseV9pbml0X25pZF9iaXRtYXDigJk6Cm1v
dW50LmM6MTY5MjoyNDogZXJyb3I6IHVua25vd24gY29udmVyc2lvbiB0eXBlIGNoYXJhY3RlciDi
gJh64oCZIGluIGZvcm1hdCBbLVdlcnJvcj1mb3JtYXQ9XQogMTY5MiB8ICAgICAgICAgICAgICAg
ICBNU0coMCwgIlx0RXJyb3I6IGYyZnNfaW5pdF9uaWRfYml0bWFwIHRydW5jYXRlIG5fbmF0cygl
dSkgdG8gIgogICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgouLi9pbmNsdWRlL2YyZnNfZnMu
aDoyODk6MzI6IG5vdGU6IGluIGRlZmluaXRpb24gb2YgbWFjcm8g4oCYTVNH4oCZCiAgMjg5IHwg
ICAgICAgICAgICAgICAgICAgICAgICAgcHJpbnRmKGZtdCwgIyNfX1ZBX0FSR1NfXyk7ICAgICAg
ICAgICAgICAgICAgICAgXAogICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBe
fn4KbW91bnQuYzoxNjkyOjI0OiBlcnJvcjogdG9vIG1hbnkgYXJndW1lbnRzIGZvciBmb3JtYXQg
Wy1XZXJyb3I9Zm9ybWF0LWV4dHJhLWFyZ3NdCiAxNjkyIHwgICAgICAgICAgICAgICAgIE1TRygw
LCAiXHRFcnJvcjogZjJmc19pbml0X25pZF9iaXRtYXAgdHJ1bmNhdGUgbl9uYXRzKCV1KSB0byAi
CiAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Ci4uL2luY2x1ZGUvZjJmc19mcy5oOjI4OToz
Mjogbm90ZTogaW4gZGVmaW5pdGlvbiBvZiBtYWNybyDigJhNU0figJkKICAyODkgfCAgICAgICAg
ICAgICAgICAgICAgICAgICBwcmludGYoZm10LCAjI19fVkFfQVJHU19fKTsgICAgICAgICAgICAg
ICAgICAgICBcCiAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+fgptb3Vu
dC5jOiBJbiBmdW5jdGlvbiDigJhidWlsZF9zaXRfZW50cmllc+KAmToKbW91bnQuYzoyNjk5OjI0
OiBlcnJvcjogdW5rbm93biBjb252ZXJzaW9uIHR5cGUgY2hhcmFjdGVyIOKAmHrigJkgaW4gZm9y
bWF0IFstV2Vycm9yPWZvcm1hdD1dCiAyNjk5IHwgICAgICAgICAgICAgICAgIE1TRygwLCAiXHRF
cnJvcjogYnVpbGRfc2l0X2VudHJpZXMgdHJ1bmNhdGUgbl9zaXRzKCV1KSB0byAiCiAgICAgIHwg
ICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+Ci4uL2luY2x1ZGUvZjJmc19mcy5oOjI4OTozMjogbm90ZTogaW4g
ZGVmaW5pdGlvbiBvZiBtYWNybyDigJhNU0figJkKICAyODkgfCAgICAgICAgICAgICAgICAgICAg
ICAgICBwcmludGYoZm10LCAjI19fVkFfQVJHU19fKTsgICAgICAgICAgICAgICAgICAgICBcCiAg
ICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+fgptb3VudC5jOjI2OTk6MjQ6
IGVycm9yOiB0b28gbWFueSBhcmd1bWVudHMgZm9yIGZvcm1hdCBbLVdlcnJvcj1mb3JtYXQtZXh0
cmEtYXJnc10KIDI2OTkgfCAgICAgICAgICAgICAgICAgTVNHKDAsICJcdEVycm9yOiBidWlsZF9z
aXRfZW50cmllcyB0cnVuY2F0ZSBuX3NpdHMoJXUpIHRvICIKICAgICAgfCAgICAgICAgICAgICAg
ICAgICAgICAgIF5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn4KLi4vaW5jbHVkZS9mMmZzX2ZzLmg6Mjg5OjMyOiBub3RlOiBpbiBkZWZpbml0aW9uIG9m
IG1hY3JvIOKAmE1TR+KAmQogIENDICAgICAgIGRlZnJhZy5vCiAgMjg5IHwgICAgICAgICAgICAg
ICAgICAgICAgICAgcHJpbnRmKGZtdCwgIyNfX1ZBX0FSR1NfXyk7ICAgICAgICAgICAgICAgICAg
ICAgXAogICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBefn4KClNpZ25lZC1v
ZmYtYnk6IEphZWdldWsgS2ltIDxqYWVnZXVrQGtlcm5lbC5vcmc+Ci0tLQogZnNjay9tb3VudC5j
IHwgMTAgKysrKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9mc2NrL21vdW50LmMgYi9mc2NrL21vdW50LmMKaW5kZXgg
ZjRkMTM2MzYxOGNlLi40NDExMjJmNmQ1OGYgMTAwNjQ0Ci0tLSBhL2ZzY2svbW91bnQuYworKysg
Yi9mc2NrL21vdW50LmMKQEAgLTE2OTAsOCArMTY5MCw5IEBAIHN0YXRpYyBpbnQgZjJmc19lYXJs
eV9pbml0X25pZF9iaXRtYXAoc3RydWN0IGYyZnNfc2JfaW5mbyAqc2JpKQogCiAJaWYgKG5hdHNf
aW5fY3Vyc3VtKGpvdXJuYWwpID4gTkFUX0pPVVJOQUxfRU5UUklFUykgewogCQlNU0coMCwgIlx0
RXJyb3I6IGYyZnNfaW5pdF9uaWRfYml0bWFwIHRydW5jYXRlIG5fbmF0cygldSkgdG8gIgotCQkJ
Ik5BVF9KT1VSTkFMX0VOVFJJRVMoJXp1KVxuIiwKLQkJCW5hdHNfaW5fY3Vyc3VtKGpvdXJuYWwp
LCBOQVRfSk9VUk5BTF9FTlRSSUVTKTsKKwkJCSJOQVRfSk9VUk5BTF9FTlRSSUVTKCV1KVxuIiwK
KwkJCW5hdHNfaW5fY3Vyc3VtKGpvdXJuYWwpLAorCQkJKHVuc2lnbmVkIGludClOQVRfSk9VUk5B
TF9FTlRSSUVTKTsKIAkJam91cm5hbC0+bl9uYXRzID0gY3B1X3RvX2xlMTYoTkFUX0pPVVJOQUxf
RU5UUklFUyk7CiAJCWMuZml4X29uID0gMTsKIAl9CkBAIC0yNjk3LDggKzI2OTgsOSBAQCBzdGF0
aWMgaW50IGJ1aWxkX3NpdF9lbnRyaWVzKHN0cnVjdCBmMmZzX3NiX2luZm8gKnNiaSkKIAogCWlm
IChzaXRzX2luX2N1cnN1bShqb3VybmFsKSA+IFNJVF9KT1VSTkFMX0VOVFJJRVMpIHsKIAkJTVNH
KDAsICJcdEVycm9yOiBidWlsZF9zaXRfZW50cmllcyB0cnVuY2F0ZSBuX3NpdHMoJXUpIHRvICIK
LQkJCSJTSVRfSk9VUk5BTF9FTlRSSUVTKCV6dSlcbiIsCi0JCQlzaXRzX2luX2N1cnN1bShqb3Vy
bmFsKSwgU0lUX0pPVVJOQUxfRU5UUklFUyk7CisJCQkiU0lUX0pPVVJOQUxfRU5UUklFUygldSlc
biIsCisJCQlzaXRzX2luX2N1cnN1bShqb3VybmFsKSwKKwkJCSh1bnNpZ25lZCBpbnQpU0lUX0pP
VVJOQUxfRU5UUklFUyk7CiAJCWpvdXJuYWwtPm5fc2l0cyA9IGNwdV90b19sZTE2KFNJVF9KT1VS
TkFMX0VOVFJJRVMpOwogCQljLmZpeF9vbiA9IDE7CiAJfQotLSAKMi41Ni4xLjk4Ny5nMmVjMGFi
NDI2MC1nb29nCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMu
c291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3Rp
bmZvL2xpbnV4LWYyZnMtZGV2ZWwK
