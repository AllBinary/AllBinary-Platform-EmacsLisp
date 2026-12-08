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

(defclass AbstractArrayListPool (JObject)
  ((f_commonStrings :initform nil)
   (f_buffers :initform nil)
   (f_cacheableInterfaceFactoryInterface :initform nil)))

(JR.registerInterfaces (quote AbstractArrayListPool) (quote (PoolInterface )))

    
(defun AbstractArrayListPool.jnew_1 (l_cacheableInterfaceFactoryInterface)
  (let ((this (make-instance 'AbstractArrayListPool)))
    (AbstractArrayListPool.jinit_1 this l_cacheableInterfaceFactoryInterface)
    this))

(defun AbstractArrayListPool.jinit_1 (this l_cacheableInterfaceFactoryInterface)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_buffers) (BasicArrayListD.jnew_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cacheableInterfaceFactoryInterface) l_cacheableInterfaceFactoryInterface)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this AbstractArrayListPool))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this AbstractArrayListPool) l_key)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AbstractArrayListPool) l_cacheableInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_buffers) l_cacheableInterface))))

    
(unless (fboundp 'jm_addArray_1) (cl-defgeneric jm_addArray_1 (this p1)))
(cl-defmethod jm_addArray_1 ((this AbstractArrayListPool) l_cacheableInterfaces)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_cacheableInterfaces))
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_buffers) (aref l_cacheableInterfaces l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "AbstractArrayListPool" "PoolInterface")


(JR.classPackage "AbstractArrayListPool" "org.allbinary.logic.util.cache")

