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
;;;; package org.allbinary.logic.util.event

(defclass AllBinaryEventCircularPool (BaseCircularPool)
  ())

    
(defun AllBinaryEventCircularPool.jnew_1 (l_max)
  (let ((this (make-instance 'AllBinaryEventCircularPool)))
    (AllBinaryEventCircularPool.jinit_1 this l_max)
    this))

(defun AllBinaryEventCircularPool.jinit_1 (this l_max)
  (JR.superInit "BaseCircularPool" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_OBJECT_ARRAY) (JR.newArray nil l_max))
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 l_max))))
  this)

    
(unless (fboundp 'jm_initAllBinaryEventCircularPool_1) (cl-defgeneric jm_initAllBinaryEventCircularPool_1 (this p1)))
(cl-defmethod jm_initAllBinaryEventCircularPool_1 ((this AllBinaryEventCircularPool) l_allBinaryEventObjectFactoryInterface)
  (let (l_size l_index)
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) 0)
        (setf l_size (jm_getSize_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_OBJECT_ARRAY) l_index) (jm_getInstance_0 l_allBinaryEventObjectFactoryInterface)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "AllBinaryEventCircularPool" "BaseCircularPool")


(JR.classPackage "AllBinaryEventCircularPool" "org.allbinary.logic.util.event")

