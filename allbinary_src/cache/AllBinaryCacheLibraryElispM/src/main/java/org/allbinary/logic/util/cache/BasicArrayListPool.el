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

(defclass BasicArrayListPool (AbstractArrayListPool)
  ())

    
(defun BasicArrayListPool.jnew_1 (l_cacheableInterfaceFactoryInterface)
  (let ((this (make-instance 'BasicArrayListPool)))
    (BasicArrayListPool.jinit_1 this l_cacheableInterfaceFactoryInterface)
    this))

(defun BasicArrayListPool.jinit_1 (this l_cacheableInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractArrayListPool" 1 this l_cacheableInterfaceFactoryInterface) nil)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this BasicArrayListPool))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_buffers)))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BasicArrayListPool) l_key)
  (let (l_size)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_buffers)))
        (if (> l_size 0)
            (progn
            (cl-return-from jreturn (jm_removeAt_1 (JR.lexicalField this 'f_buffers) (JR.i32 (- l_size 1)))))
            (progn
            (cl-return-from jreturn (jm_getInstance_1 (JR.lexicalField this 'f_cacheableInterfaceFactoryInterface) l_key)))))))

    
(unless (fboundp 'jm_addAll_1) (cl-defgeneric jm_addAll_1 (this p1)))
(cl-defmethod jm_addAll_1 ((this BasicArrayListPool) l_usedList)
  (let (l_anyType l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 l_usedList))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_anyType (aref (slot-value l_usedList 'f_objectArray) l_index))
            (jm_add_1 this l_anyType)))))
        (jm_clear_0 l_usedList))))

    
(unless (fboundp 'jm_releaseUsedBackToPool_1) (cl-defgeneric jm_releaseUsedBackToPool_1 (this p1)))
(cl-defmethod jm_releaseUsedBackToPool_1 ((this BasicArrayListPool) l_usedList)
  (let (l_list l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 l_usedList))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_list (aref (slot-value l_usedList 'f_objectArray) l_index))
            (if (= (jm_size_0 l_list) 0)
                (progn
                (jm_removeAt_1 l_usedList l_index)
                (jm_add_1 this l_list))))))))))
(JR.inheritStatics "BasicArrayListPool" "AbstractArrayListPool")


(JR.classPackage "BasicArrayListPool" "org.allbinary.logic.util.cache")

