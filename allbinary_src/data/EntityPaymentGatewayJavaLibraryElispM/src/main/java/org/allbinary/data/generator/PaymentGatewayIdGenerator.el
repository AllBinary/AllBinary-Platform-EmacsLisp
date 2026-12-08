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
;;;; package org.allbinary.data.generator

(defclass PaymentGatewayIdGenerator (UniqueIdGenerator)
  ((f_IDFILE :initform nil)))

    
(defun PaymentGatewayIdGenerator.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayIdGenerator)))
    (PaymentGatewayIdGenerator.jinit_0 this)
    this))

(defun PaymentGatewayIdGenerator.jinit_0 (this)
  (JR.superInit "UniqueIdGenerator" 0 this)
    (setf (slot-value this 'f_IDFILE) "paymentgatewayId")
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IDFILE))
        (jm_append_1 l_stringBuffer (UniqueIdGenerator.jstatic_EXT))
        (JR.superCall (quote UniqueIdGenerator) (function jm_setFile_2) this (jm_toString_0 l_stringBuffer) (JR.lexicalField this 'f_IDFILE))))
  this)
(JR.inheritStatics "PaymentGatewayIdGenerator" "UniqueIdGenerator")


(JR.classPackage "PaymentGatewayIdGenerator" "org.allbinary.data.generator")

