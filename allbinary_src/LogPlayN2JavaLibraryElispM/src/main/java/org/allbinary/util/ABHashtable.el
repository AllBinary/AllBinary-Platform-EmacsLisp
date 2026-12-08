;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.util

(defclass ABHashtable (Hashtable)
  ())

    
(defun ABHashtable.jnew_0 ()
  (let ((this (make-instance 'ABHashtable)))
    (ABHashtable.jinit_0 this)
    this))

(defun ABHashtable.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Hashtable" 0 this) nil)))
  this)

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_size_0) this)))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_isEmpty_0) this)))))

    
(unless (fboundp 'jm_elements_0) (cl-defgeneric jm_elements_0 (this)))
(cl-defmethod jm_elements_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_elements_0) this)))))

    
(unless (fboundp 'jm_contains_1) (cl-defgeneric jm_contains_1 (this p1)))
(cl-defmethod jm_contains_1 ((this ABHashtable) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_contains_1) this l_value)))))

    
(unless (fboundp 'jm_containsValue_1) (cl-defgeneric jm_containsValue_1 (this p1)))
(cl-defmethod jm_containsValue_1 ((this ABHashtable) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_containsValue_1) this l_value)))))

    
(unless (fboundp 'jm_containsKey_1) (cl-defgeneric jm_containsKey_1 (this p1)))
(cl-defmethod jm_containsKey_1 ((this ABHashtable) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_containsKey_1) this l_key)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this ABHashtable) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_get_1) this l_key)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Hashtable) (function jm_clear_0) this))))

    
(unless (fboundp 'jm_clone_0) (cl-defgeneric jm_clone_0 (this)))
(cl-defmethod jm_clone_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_clone_0) this)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_toString_0) this)))))

    
(unless (fboundp 'jm_equals_1) (cl-defgeneric jm_equals_1 (this p1)))
(cl-defmethod jm_equals_1 ((this ABHashtable) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_equals_1) this l_obj)))))

    
(unless (fboundp 'jm_hashCode_0) (cl-defgeneric jm_hashCode_0 (this)))
(cl-defmethod jm_hashCode_0 ((this ABHashtable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Hashtable) (function jm_hashCode_0) this)))))
(JR.inheritStatics "ABHashtable" "Hashtable")


(JR.classPackage "ABHashtable" "org.allbinary.util")

