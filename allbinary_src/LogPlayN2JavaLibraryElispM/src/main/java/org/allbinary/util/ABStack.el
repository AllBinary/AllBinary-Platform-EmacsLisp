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

(defclass ABStack (Stack)
  ())

(defun ABStack.jnew_0 ()
  (let ((this (make-instance 'ABStack)))
    (ABStack.jinit_0 this)
    this))

(defun ABStack.jinit_0 (this)
  (JR.superInit "Stack" 0 this)
  this)

    
(unless (fboundp 'jm_push_1) (cl-defgeneric jm_push_1 (this p1)))
(cl-defmethod jm_push_1 ((this ABStack) l_item)
  (if (or (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'E) (not (JR.instanceOf l_item 'E)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_push_1) this l_item))))))

    
(unless (fboundp 'jm_pop_0) (cl-defgeneric jm_pop_0 (this)))
(cl-defmethod jm_pop_0 ((this ABStack))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_pop_0) this)))))

    
(unless (fboundp 'jm_peek_0) (cl-defgeneric jm_peek_0 (this)))
(cl-defmethod jm_peek_0 ((this ABStack))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_peek_0) this)))))

    
(unless (fboundp 'jm_empty_0) (cl-defgeneric jm_empty_0 (this)))
(cl-defmethod jm_empty_0 ((this ABStack))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_empty_0) this)))))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this ABStack) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_search_1) this l_obj)))))

    
(unless (fboundp 'jm_removeElement_1) (cl-defgeneric jm_removeElement_1 (this p1)))
(cl-defmethod jm_removeElement_1 ((this ABStack) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Stack) (function jm_removeElement_1) this l_obj)))))
(JR.inheritStatics "ABStack" "Stack")


(JR.classPackage "ABStack" "org.allbinary.util")

