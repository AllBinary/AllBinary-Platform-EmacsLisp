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

(defclass ABHashMap (HashMap)
  ())

(defun ABHashMap.jnew_0 ()
  (let ((this (make-instance 'ABHashMap)))
    (ABHashMap.jinit_0 this)
    this))

(defun ABHashMap.jinit_0 (this)
  (JR.superInit "HashMap" 0 this)
  this)

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_size_0) this)))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_isEmpty_0) this)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this ABHashMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_get_1) this l_key)))))

    
(unless (fboundp 'jm_containsKey_1) (cl-defgeneric jm_containsKey_1 (this p1)))
(cl-defmethod jm_containsKey_1 ((this ABHashMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_containsKey_1) this l_key)))))

    
(unless (fboundp 'jm_put_2) (cl-defgeneric jm_put_2 (this p1 p2)))
(cl-defmethod jm_put_2 ((this ABHashMap) l_key l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_put_2) this l_key l_value)))))

    
(unless (fboundp 'jm_putAll_1) (cl-defgeneric jm_putAll_1 (this p1)))
(cl-defmethod jm_putAll_1 ((this ABHashMap) l_map)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HashMap) (function jm_putAll_1) this l_map))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this ABHashMap) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_remove_1) this l_key)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HashMap) (function jm_clear_0) this))))

    
(unless (fboundp 'jm_containsValue_1) (cl-defgeneric jm_containsValue_1 (this p1)))
(cl-defmethod jm_containsValue_1 ((this ABHashMap) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_containsValue_1) this l_value)))))

    
(unless (fboundp 'jm_keySet_0) (cl-defgeneric jm_keySet_0 (this)))
(cl-defmethod jm_keySet_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_keySet_0) this)))))

    
(unless (fboundp 'jm_entrySet_0) (cl-defgeneric jm_entrySet_0 (this)))
(cl-defmethod jm_entrySet_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_entrySet_0) this)))))

    
(unless (fboundp 'jm_getOrDefault_2) (cl-defgeneric jm_getOrDefault_2 (this p1 p2)))
(cl-defmethod jm_getOrDefault_2 ((this ABHashMap) l_key l_defaultValue)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_getOrDefault_2) this l_key l_defaultValue)))))

    
(unless (fboundp 'jm_putIfAbsent_2) (cl-defgeneric jm_putIfAbsent_2 (this p1 p2)))
(cl-defmethod jm_putIfAbsent_2 ((this ABHashMap) l_key l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_putIfAbsent_2) this l_key l_value)))))

    
(unless (fboundp 'jm_clone_0) (cl-defgeneric jm_clone_0 (this)))
(cl-defmethod jm_clone_0 ((this ABHashMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HashMap) (function jm_clone_0) this)))))
(JR.inheritStatics "ABHashMap" "HashMap")


(JR.classPackage "ABHashMap" "org.allbinary.util")

