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

(defclass IndexedBasicArrayListCache (BaseBasicArrayListCache)
  ((f_commonStrings :initform nil)
   (f_size :initform 0)
   (f_index :initform 0)))

(JR.registerInterfaces (quote IndexedBasicArrayListCache) (quote (CacheInterface )))

    
(defun IndexedBasicArrayListCache.jm_createCache_1 (l_size)
  (let (l_indexedBasicArrayListCache)
    (cl-block jreturn
        (setf l_indexedBasicArrayListCache (IndexedBasicArrayListCache.jnew_0))
        (jm_init_1 l_indexedBasicArrayListCache l_size)
        (cl-return-from jreturn l_indexedBasicArrayListCache))))

    
(defun IndexedBasicArrayListCache.jnew_0 ()
  (let ((this (make-instance 'IndexedBasicArrayListCache)))
    (IndexedBasicArrayListCache.jinit_0 this)
    this))

(defun IndexedBasicArrayListCache.jinit_0 (this)
  (JR.superInit "BaseBasicArrayListCache" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_size) 0)
    (setf (slot-value this 'f_index) 0)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this IndexedBasicArrayListCache) l_size)
  (let (l_index)
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_size) l_size)
            (progn
            (jm_ensureCapacity_1 (JR.lexicalField this 'f_list) l_size)
            (progn
                (setf l_index (JR.i32 (- l_size 1)))
                (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_size))
                    (cl-block jcontinue
                (jm_addDefault_0 this))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (setf (JR.lexicalField this 'f_size) l_size))))))

    
(unless (fboundp 'jm_getAt_1) (cl-defgeneric jm_getAt_1 (this p1)))
(cl-defmethod jm_getAt_1 ((this IndexedBasicArrayListCache) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_addDefault_0) (cl-defgeneric jm_addDefault_0 (this)))
(cl-defmethod jm_addDefault_0 ((this IndexedBasicArrayListCache))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addObject_1) (cl-defgeneric jm_addObject_1 (this p1)))
(cl-defmethod jm_addObject_1 ((this IndexedBasicArrayListCache) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_anyType))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this IndexedBasicArrayListCache) l_cacheableInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_cacheableInterface))))

    
(unless (fboundp 'jm_addArray_1) (cl-defgeneric jm_addArray_1 (this p1)))
(cl-defmethod jm_addArray_1 ((this IndexedBasicArrayListCache) l_cacheableInterfaces)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Imple")))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this IndexedBasicArrayListCache))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_index) 0))))
(JR.inheritStatics "IndexedBasicArrayListCache" "BaseBasicArrayListCache")
(JR.inheritStatics "IndexedBasicArrayListCache" "CacheInterface")


(JR.classPackage "IndexedBasicArrayListCache" "org.allbinary.logic.util.cache")

