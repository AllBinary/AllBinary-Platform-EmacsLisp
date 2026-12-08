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
;;;; package org.allbinary.bounds

(defclass BoundsVisitorInterface (JObject)
  ())

(defun BoundsVisitorInterface.jnew_0 ()
  (let ((this (make-instance 'BoundsVisitorInterface)))
    (BoundsVisitorInterface.jinit_0 this)
    this))

(defun BoundsVisitorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getX")))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getY")))

    
(unless (fboundp 'jm_maxX_0) (cl-defgeneric jm_maxX_0 (this)))
(cl-defmethod jm_maxX_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "maxX")))

    
(unless (fboundp 'jm_maxY_0) (cl-defgeneric jm_maxY_0 (this)))
(cl-defmethod jm_maxY_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "maxY")))

    
(unless (fboundp 'jm_minX_0) (cl-defgeneric jm_minX_0 (this)))
(cl-defmethod jm_minX_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "minX")))

    
(unless (fboundp 'jm_minY_0) (cl-defgeneric jm_minY_0 (this)))
(cl-defmethod jm_minY_0 ((this BoundsVisitorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "minY")))


(JR.classPackage "BoundsVisitorInterface" "org.allbinary.bounds")

