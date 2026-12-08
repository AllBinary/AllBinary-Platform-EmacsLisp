;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.advertisement.search

(defclass AdvertisementSearchData (JObject)
  ((f_TITLE :initform nil)
   (f_PRICE :initform nil)
   (f_RELEVANCY :initform nil)
   (f_POPULARITY :initform nil)))

(defvar AdvertisementSearchData.jcell_instance :jnone)
(defun AdvertisementSearchData.jstatic_instance ()
  (when (eq AdvertisementSearchData.jcell_instance :jnone) (setq AdvertisementSearchData.jcell_instance nil) (setq AdvertisementSearchData.jcell_instance (AdvertisementSearchData.jnew_0)))
  AdvertisementSearchData.jcell_instance)
(defun AdvertisementSearchData.jset_instance (value) (setq AdvertisementSearchData.jcell_instance value))
(gv-define-simple-setter AdvertisementSearchData.jstatic_instance AdvertisementSearchData.jset_instance)

    
(defun AdvertisementSearchData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvertisementSearchData.jstatic_instance)))))

    
(defun AdvertisementSearchData.jnew_0 ()
  (let ((this (make-instance 'AdvertisementSearchData)))
    (AdvertisementSearchData.jinit_0 this)
    this))

(defun AdvertisementSearchData.jinit_0 (this)
    (setf (slot-value this 'f_TITLE) "AFFILIATE_TITLE")
    (setf (slot-value this 'f_PRICE) "AFFILIATE_PRICE")
    (setf (slot-value this 'f_RELEVANCY) "AFFILIATE_RELEVANCY")
    (setf (slot-value this 'f_POPULARITY) "AFFILIATE_POPULARITY")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AdvertisementSearchData" "org.allbinary.business.advertisement.search")

