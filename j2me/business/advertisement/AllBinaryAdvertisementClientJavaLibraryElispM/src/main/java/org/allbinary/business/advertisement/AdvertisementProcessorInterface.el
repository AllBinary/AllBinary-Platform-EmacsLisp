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

(defclass AdvertisementProcessorInterface (JObject)
  ())

(defun AdvertisementProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'AdvertisementProcessorInterface)))
    (AdvertisementProcessorInterface.jinit_0 this)
    this))

(defun AdvertisementProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this AdvertisementProcessorInterface))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this AdvertisementProcessorInterface))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this AdvertisementProcessorInterface))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "AdvertisementProcessorInterface" "org.allbinary.business.advertisement")

