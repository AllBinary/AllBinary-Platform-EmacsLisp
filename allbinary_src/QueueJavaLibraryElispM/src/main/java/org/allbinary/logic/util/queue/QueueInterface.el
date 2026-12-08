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
;;;; package org.allbinary.logic.util.queue

(defclass QueueInterface (JObject)
  ())

(defun QueueInterface.jnew_0 ()
  (let ((this (make-instance 'QueueInterface)))
    (QueueInterface.jinit_0 this)
    this))

(defun QueueInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_offer_1) (cl-defgeneric jm_offer_1 (this p1)))
(cl-defmethod jm_offer_1 ((this QueueInterface) l_anyType)
  (JR.throw (JR.newException "AbstractMethodError" "offer")))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this QueueInterface) l_anyType)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))

    
(unless (fboundp 'jm_remove_0) (cl-defgeneric jm_remove_0 (this)))
(cl-defmethod jm_remove_0 ((this QueueInterface))
  (JR.throw (JR.newException "AbstractMethodError" "remove")))


(JR.classPackage "QueueInterface" "org.allbinary.logic.util.queue")

