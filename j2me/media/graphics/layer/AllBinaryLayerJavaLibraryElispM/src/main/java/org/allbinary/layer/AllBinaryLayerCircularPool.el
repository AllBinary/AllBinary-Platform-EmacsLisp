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
;;;; package org.allbinary.layer

(defclass AllBinaryLayerCircularPool (BaseCircularPool)
  ())

    
(defun AllBinaryLayerCircularPool.jnew_0 ()
  (let ((this (make-instance 'AllBinaryLayerCircularPool)))
    (AllBinaryLayerCircularPool.jinit_0 this)
    this))

(defun AllBinaryLayerCircularPool.jinit_0 (this)
  (JR.superInit "BaseCircularPool" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_initAllBinaryLayerCircularPool_2) (cl-defgeneric jm_initAllBinaryLayerCircularPool_2 (this p1 p2)))
(cl-defmethod jm_initAllBinaryLayerCircularPool_2 ((this AllBinaryLayerCircularPool) l_allbinaryLayerFactoryInterface l_total)
  (let (l_localIndex)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 l_total))
        (setf (JR.lexicalField this 'f_OBJECT_ARRAY) (JR.newArray nil l_total))
        (progn
            (setf l_localIndex 0)
            (cl-block jbreak (while (< l_localIndex l_total)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_OBJECT_ARRAY) l_localIndex) (jm_getInstance_0 l_allbinaryLayerFactoryInterface)))
                (setf l_localIndex (JR.i32 (+ l_localIndex 1)))))))))
(JR.inheritStatics "AllBinaryLayerCircularPool" "BaseCircularPool")


(JR.classPackage "AllBinaryLayerCircularPool" "org.allbinary.layer")

