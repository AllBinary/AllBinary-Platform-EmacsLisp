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

(defclass BaseCircularPool (JObject)
  ((f_circularIndexUtil :initform nil)
   (f_OBJECT_ARRAY :initform nil)))

(defun BaseCircularPool.jnew_0 ()
  (let ((this (make-instance 'BaseCircularPool)))
    (BaseCircularPool.jinit_0 this)
    this))

(defun BaseCircularPool.jinit_0 (this)
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL))
    (setf (slot-value this 'f_OBJECT_ARRAY) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT_ARRAY))
  this)

    
(unless (fboundp 'jm_getNextInstance_0) (cl-defgeneric jm_getNextInstance_0 (this)))
(cl-defmethod jm_getNextInstance_0 ((this BaseCircularPool))
  (let (l_anyType)
    (cl-block jreturn
        (setf l_anyType (aref (JR.lexicalField this 'f_OBJECT_ARRAY) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (cl-return-from jreturn l_anyType))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BaseCircularPool) l_allBinaryObjectFactoryInterface)
  (let (l_size l_index)
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) 0)
        (setf l_size (jm_getSize_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_OBJECT_ARRAY) l_index) (jm_getInstance_0 l_allBinaryObjectFactoryInterface)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BaseCircularPool) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_OBJECT_ARRAY) l_index)))))


(JR.classPackage "BaseCircularPool" "org.allbinary.logic.util.cache")

