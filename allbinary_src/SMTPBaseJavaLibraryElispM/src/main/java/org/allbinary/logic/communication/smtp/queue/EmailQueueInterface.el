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
;;;; package org.allbinary.logic.communication.smtp.queue

(defclass EmailQueueInterface (JObject)
  ())

(defun EmailQueueInterface.jnew_0 ()
  (let ((this (make-instance 'EmailQueueInterface)))
    (EmailQueueInterface.jinit_0 this)
    this))

(defun EmailQueueInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_offer_1) (cl-defgeneric jm_offer_1 (this p1)))
(cl-defmethod jm_offer_1 ((this EmailQueueInterface) l_emailInterface)
  (JR.throw (JR.newException "AbstractMethodError" "offer")))

    
(unless (fboundp 'jm_remove_0) (cl-defgeneric jm_remove_0 (this)))
(cl-defmethod jm_remove_0 ((this EmailQueueInterface))
  (JR.throw (JR.newException "AbstractMethodError" "remove")))


(JR.classPackage "EmailQueueInterface" "org.allbinary.logic.communication.smtp.queue")

