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

(defclass BasicArrayListResetablePool (AbstractArrayListPool)
  ())

    
(defun BasicArrayListResetablePool.jnew_1 (l_cacheableInterfaceFactoryInterface)
  (let ((this (make-instance 'BasicArrayListResetablePool)))
    (BasicArrayListResetablePool.jinit_1 this l_cacheableInterfaceFactoryInterface)
    this))

(defun BasicArrayListResetablePool.jinit_1 (this l_cacheableInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractArrayListPool" 1 this l_cacheableInterfaceFactoryInterface) nil)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this BasicArrayListResetablePool))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BasicArrayListResetablePool) l_key)
  (let (l_size)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_buffers)))
        (if (> l_size 0)
            (progn
            (cl-return-from jreturn (jm_removeAt_1 (JR.lexicalField this 'f_buffers) (JR.i32 (- l_size 1)))))
            (progn
            (cl-return-from jreturn (jm_getInstance_1 (JR.lexicalField this 'f_cacheableInterfaceFactoryInterface) l_key)))))))
(JR.inheritStatics "BasicArrayListResetablePool" "AbstractArrayListPool")


(JR.classPackage "BasicArrayListResetablePool" "org.allbinary.logic.util.cache")

