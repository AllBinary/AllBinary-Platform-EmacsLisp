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
;;;; package views.generic.inventory

(defclass InventorySearchLoopInfo (JObject)
  ((f_lastPage :initform 0)
   (f_currentPage :initform 0)
   (f_numberOfResultsOnCurrentPage :initform 0)
   (f_numberOfResults :initform 0)
   (f_CURRENT :initform nil)
   (f_NUM :initform nil)
   (f_LAST :initform nil)))

(defun InventorySearchLoopInfo.jnew_0 ()
  (let ((this (make-instance 'InventorySearchLoopInfo)))
    (InventorySearchLoopInfo.jinit_0 this)
    this))

(defun InventorySearchLoopInfo.jinit_0 (this)
    (setf (slot-value this 'f_lastPage) (JR.i32 (- 1)))
    (setf (slot-value this 'f_currentPage) (JR.i32 (- 1)))
    (setf (slot-value this 'f_numberOfResultsOnCurrentPage) 0)
    (setf (slot-value this 'f_numberOfResults) 0)
    (setf (slot-value this 'f_CURRENT) "current: ")
    (setf (slot-value this 'f_NUM) " num: ")
    (setf (slot-value this 'f_LAST) " last: ")
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this InventorySearchLoopInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CURRENT))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentPage))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_NUM))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_numberOfResults))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAST))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_lastPage))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "InventorySearchLoopInfo" "views.generic.inventory")

