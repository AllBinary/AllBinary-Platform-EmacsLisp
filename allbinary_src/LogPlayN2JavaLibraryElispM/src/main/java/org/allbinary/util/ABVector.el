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

(defclass ABVector (Vector)
  ())

(defun ABVector.jnew_0 ()
  (let ((this (make-instance 'ABVector)))
    (ABVector.jinit_0 this)
    this))

(defun ABVector.jinit_0 (this)
  (JR.superInit "Vector" 0 this)
  this)

    
(unless (fboundp 'jm_ensureCapacity_1) (cl-defgeneric jm_ensureCapacity_1 (this p1)))
(cl-defmethod jm_ensureCapacity_1 ((this ABVector) l_minCapacity)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_ensureCapacity_1) this l_minCapacity))))

    
(unless (fboundp 'jm_capacity_0) (cl-defgeneric jm_capacity_0 (this)))
(cl-defmethod jm_capacity_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_capacity_0) this)))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_size_0) this)))))

    
(unless (fboundp 'jm_isEmpty_0) (cl-defgeneric jm_isEmpty_0 (this)))
(cl-defmethod jm_isEmpty_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_isEmpty_0) this)))))

    
(unless (fboundp 'jm_contains_1) (cl-defgeneric jm_contains_1 (this p1)))
(cl-defmethod jm_contains_1 ((this ABVector) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_contains_1) this l_obj)))))

    
(unless (fboundp 'jm_indexOf_1) (cl-defgeneric jm_indexOf_1 (this p1)))
(cl-defmethod jm_indexOf_1 ((this ABVector) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_indexOf_1) this l_obj)))))

    
(unless (fboundp 'jm_lastIndexOf_1) (cl-defgeneric jm_lastIndexOf_1 (this p1)))
(cl-defmethod jm_lastIndexOf_1 ((this ABVector) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_lastIndexOf_1) this l_obj)))))

    
(unless (fboundp 'jm_elementAt_1) (cl-defgeneric jm_elementAt_1 (this p1)))
(cl-defmethod jm_elementAt_1 ((this ABVector) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_elementAt_1) this l_index)))))

    
(unless (fboundp 'jm_firstElement_0) (cl-defgeneric jm_firstElement_0 (this)))
(cl-defmethod jm_firstElement_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_firstElement_0) this)))))

    
(unless (fboundp 'jm_lastElement_0) (cl-defgeneric jm_lastElement_0 (this)))
(cl-defmethod jm_lastElement_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_lastElement_0) this)))))

    
(unless (fboundp 'jm_setElementAt_2) (cl-defgeneric jm_setElementAt_2 (this p1 p2)))
(cl-defmethod jm_setElementAt_2 ((this ABVector) l_obj l_index)
  (if (or (and l_obj (with-no-warnings (cl-next-method-p)) (cl-find-class 'E) (not (JR.instanceOf l_obj 'E)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_setElementAt_2) this l_obj l_index)))))

    
(unless (fboundp 'jm_removeElementAt_1) (cl-defgeneric jm_removeElementAt_1 (this p1)))
(cl-defmethod jm_removeElementAt_1 ((this ABVector) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_removeElementAt_1) this l_index))))

    
(unless (fboundp 'jm_addElement_1) (cl-defgeneric jm_addElement_1 (this p1)))
(cl-defmethod jm_addElement_1 ((this ABVector) l_obj)
  (if (or (and l_obj (with-no-warnings (cl-next-method-p)) (cl-find-class 'E) (not (JR.instanceOf l_obj 'E)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_addElement_1) this l_obj)))))

    
(unless (fboundp 'jm_insertElementAt_2) (cl-defgeneric jm_insertElementAt_2 (this p1 p2)))
(cl-defmethod jm_insertElementAt_2 ((this ABVector) l_obj l_index)
  (if (or (and l_obj (with-no-warnings (cl-next-method-p)) (cl-find-class 'E) (not (JR.instanceOf l_obj 'E)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_insertElementAt_2) this l_obj l_index)))))

    
(unless (fboundp 'jm_removeElement_1) (cl-defgeneric jm_removeElement_1 (this p1)))
(cl-defmethod jm_removeElement_1 ((this ABVector) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_removeElement_1) this l_obj)))))

    
(unless (fboundp 'jm_removeAllElements_0) (cl-defgeneric jm_removeAllElements_0 (this)))
(cl-defmethod jm_removeAllElements_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_removeAllElements_0) this))))

    
(unless (fboundp 'jm_clone_0) (cl-defgeneric jm_clone_0 (this)))
(cl-defmethod jm_clone_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_clone_0) this)))))

    
(unless (fboundp 'jm_toArray_0) (cl-defgeneric jm_toArray_0 (this)))
(cl-defmethod jm_toArray_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_toArray_0) this)))))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this ABVector) l_index l_element)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_set_2) this l_index l_element)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ABVector) l_element)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_add_1) this l_element)))))

    
(JR.defmethod jm_remove_1 ((this ABVector) l_obj)
  (JR.overload (list
    (list (lambda ( l_obj) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_remove_1) this l_obj))))) (list "L:Any"))
    (list (lambda ( l_index) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_remove_1) this l_index))))) (list "I"))) l_obj))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this ABVector) l_index l_element)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_add_2) this l_index l_element))))

    
    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_clear_0) this))))

    
(unless (fboundp 'jm_equals_1) (cl-defgeneric jm_equals_1 (this p1)))
(cl-defmethod jm_equals_1 ((this ABVector) l_obj)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_equals_1) this l_obj)))))

    
(unless (fboundp 'jm_hashCode_0) (cl-defgeneric jm_hashCode_0 (this)))
(cl-defmethod jm_hashCode_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_hashCode_0) this)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ABVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Vector) (function jm_toString_0) this)))))

    
(unless (fboundp 'jm_removeRange_2) (cl-defgeneric jm_removeRange_2 (this p1 p2)))
(cl-defmethod jm_removeRange_2 ((this ABVector) l_fromIndex l_toIndex)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Vector) (function jm_removeRange_2) this l_fromIndex l_toIndex))))
(JR.inheritStatics "ABVector" "Vector")


(JR.classPackage "ABVector" "org.allbinary.util")

