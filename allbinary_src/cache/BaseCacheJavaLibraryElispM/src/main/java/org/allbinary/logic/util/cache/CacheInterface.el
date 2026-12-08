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
;;;; package org.allbinary.logic.util.cache

(defclass CacheInterface (JObject)
  ())

(defun CacheInterface.jnew_0 ()
  (let ((this (make-instance 'CacheInterface)))
    (CacheInterface.jinit_0 this)
    this))

(defun CacheInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this CacheInterface) l_cacheableInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_addArray_1) (cl-defgeneric jm_addArray_1 (this p1)))
(cl-defmethod jm_addArray_1 ((this CacheInterface) l_cacheableInterfaces)
  (JR.throw (JR.newException "AbstractMethodError" "addArray")))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this CacheInterface))
  (JR.throw (JR.newException "AbstractMethodError" "clear")))


(JR.classPackage "CacheInterface" "org.allbinary.logic.util.cache")

