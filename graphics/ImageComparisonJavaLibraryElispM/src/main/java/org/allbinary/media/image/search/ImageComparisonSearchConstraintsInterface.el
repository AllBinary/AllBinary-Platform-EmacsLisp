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
;;;; package org.allbinary.media.image.search

(defclass ImageComparisonSearchConstraintsInterface (JObject)
  ())

(defun ImageComparisonSearchConstraintsInterface.jnew_0 ()
  (let ((this (make-instance 'ImageComparisonSearchConstraintsInterface)))
    (ImageComparisonSearchConstraintsInterface.jinit_0 this)
    this))

(defun ImageComparisonSearchConstraintsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getStatisticalMatchConstraintsVector_0) (cl-defgeneric jm_getStatisticalMatchConstraintsVector_0 (this)))
(cl-defmethod jm_getStatisticalMatchConstraintsVector_0 ((this ImageComparisonSearchConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStatisticalMatchConstraintsVector")))


(JR.classPackage "ImageComparisonSearchConstraintsInterface" "org.allbinary.media.image.search")

