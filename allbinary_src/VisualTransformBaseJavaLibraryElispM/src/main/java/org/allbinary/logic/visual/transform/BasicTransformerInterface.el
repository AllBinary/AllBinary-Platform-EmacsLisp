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
;;;; package org.allbinary.logic.visual.transform

(defclass BasicTransformerInterface (JObject)
  ())

(JR.registerInterfaces (quote BasicTransformerInterface) (quote (CompositeTransformInfoInterface )))

(defun BasicTransformerInterface.jnew_0 ()
  (let ((this (make-instance 'BasicTransformerInterface)))
    (BasicTransformerInterface.jinit_0 this)
    this))

(defun BasicTransformerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setInputStream_1) (cl-defgeneric jm_setInputStream_1 (this p1)))
(cl-defmethod jm_setInputStream_1 ((this BasicTransformerInterface) l_inputStream)
  (JR.throw (JR.newException "AbstractMethodError" "setInputStream")))

    
(unless (fboundp 'jm_setURIResolver_1) (cl-defgeneric jm_setURIResolver_1 (this p1)))
(cl-defmethod jm_setURIResolver_1 ((this BasicTransformerInterface) l_uriResolver)
  (JR.throw (JR.newException "AbstractMethodError" "setURIResolver")))

    
(unless (fboundp 'jm_getStreamSource_0) (cl-defgeneric jm_getStreamSource_0 (this)))
(cl-defmethod jm_getStreamSource_0 ((this BasicTransformerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStreamSource")))

    
(unless (fboundp 'jm_getInputStream_0) (cl-defgeneric jm_getInputStream_0 (this)))
(cl-defmethod jm_getInputStream_0 ((this BasicTransformerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputStream")))

    
(unless (fboundp 'jm_getURIResolver_0) (cl-defgeneric jm_getURIResolver_0 (this)))
(cl-defmethod jm_getURIResolver_0 ((this BasicTransformerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getURIResolver")))

    
(unless (fboundp 'jm_translate_1) (cl-defgeneric jm_translate_1 (this p1)))
(cl-defmethod jm_translate_1 ((this BasicTransformerInterface) l_xmlDocumentStr)
  (JR.throw (JR.newException "AbstractMethodError" "translate")))
(JR.inheritStatics "BasicTransformerInterface" "CompositeTransformInfoInterface")


(JR.classPackage "BasicTransformerInterface" "org.allbinary.logic.visual.transform")

