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
;;;; package org.allbinary.business.advertisement.area

(defclass AdvertisementAreaData (JObject)
  ((f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_CONSTRAINTS :initform nil)))

(defvar AdvertisementAreaData.jcell_instance :jnone)
(defun AdvertisementAreaData.jstatic_instance ()
  (when (eq AdvertisementAreaData.jcell_instance :jnone) (setq AdvertisementAreaData.jcell_instance nil) (setq AdvertisementAreaData.jcell_instance (AdvertisementAreaData.jnew_0)))
  AdvertisementAreaData.jcell_instance)
(defun AdvertisementAreaData.jset_instance (value) (setq AdvertisementAreaData.jcell_instance value))
(gv-define-simple-setter AdvertisementAreaData.jstatic_instance AdvertisementAreaData.jset_instance)

    
(defun AdvertisementAreaData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdvertisementAreaData.jstatic_instance)))))

    
(defun AdvertisementAreaData.jnew_0 ()
  (let ((this (make-instance 'AdvertisementAreaData)))
    (AdvertisementAreaData.jinit_0 this)
    this))

(defun AdvertisementAreaData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "ADVERTISEMENT_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "ADVERTISEMENT_DESCRIPTION")
    (setf (slot-value this 'f_CONSTRAINTS) "ADVERTISEMENT_CONSTRAINTS")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AdvertisementAreaData" "org.allbinary.business.advertisement.area")

