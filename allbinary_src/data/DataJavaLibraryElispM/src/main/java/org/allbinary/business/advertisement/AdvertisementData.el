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
;;;; package org.allbinary.business.advertisement

(defclass AdvertisementData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)))

(defvar AdvertisementData.jcell_instance :jnone)
(defun AdvertisementData.jstatic_instance ()
  (when (eq AdvertisementData.jcell_instance :jnone) (setq AdvertisementData.jcell_instance nil) (setq AdvertisementData.jcell_instance (AdvertisementData.jnew_0)))
  AdvertisementData.jcell_instance)
(defun AdvertisementData.jset_instance (value) (setq AdvertisementData.jcell_instance value))
(gv-define-simple-setter AdvertisementData.jstatic_instance AdvertisementData.jset_instance)

    
(defun AdvertisementData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvertisementData.jstatic_instance)))))

    
(defun AdvertisementData.jnew_0 ()
  (let ((this (make-instance 'AdvertisementData)))
    (AdvertisementData.jinit_0 this)
    this))

(defun AdvertisementData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "ADVERTISEMENT_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "ADVERTISEMENT_DESCRIPTION")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AdvertisementData" "org.allbinary.business.advertisement")

