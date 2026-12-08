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
;;;; package org.allbinary.graphics.color

(defclass BasicColorCacheFactory (JObject)
  ((f_hashtable :initform nil)))

(defvar BasicColorCacheFactory.jcell_instance :jnone)
(defun BasicColorCacheFactory.jstatic_instance ()
  (when (eq BasicColorCacheFactory.jcell_instance :jnone) (setq BasicColorCacheFactory.jcell_instance nil) (setq BasicColorCacheFactory.jcell_instance (BasicColorCacheFactory.jnew_0)))
  BasicColorCacheFactory.jcell_instance)
(defun BasicColorCacheFactory.jset_instance (value) (setq BasicColorCacheFactory.jcell_instance value))
(gv-define-simple-setter BasicColorCacheFactory.jstatic_instance BasicColorCacheFactory.jset_instance)

    
(defun BasicColorCacheFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicColorCacheFactory.jstatic_instance)))))

    
(defun BasicColorCacheFactory.jnew_0 ()
  (let ((this (make-instance 'BasicColorCacheFactory)))
    (BasicColorCacheFactory.jinit_0 this)
    this))

(defun BasicColorCacheFactory.jinit_0 (this)
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BasicColorCacheFactory) l_basicDefaultColor)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) (jm_intValue_0 l_basicDefaultColor) l_basicDefaultColor))))

    
(unless (fboundp 'jm_getAndOrCreate_1) (cl-defgeneric jm_getAndOrCreate_1 (this p1)))
(cl-defmethod jm_getAndOrCreate_1 ((this BasicColorCacheFactory) l_integer)
  (let (l_basicColor)
    (cl-block jreturn
        (setf l_basicColor (jm_get_1 (JR.lexicalField this 'f_hashtable) l_integer))
        (if (null l_basicColor)
            (progn
            (setf l_basicColor (jm_createInstance_1 (BasicColorFactory.jm_getInstance_0) (jm_intValue_0 l_integer)))
            (jm_put_2 (JR.lexicalField this 'f_hashtable) l_integer l_basicColor)))
        (cl-return-from jreturn l_basicColor))))


(JR.classPackage "BasicColorCacheFactory" "org.allbinary.graphics.color")

