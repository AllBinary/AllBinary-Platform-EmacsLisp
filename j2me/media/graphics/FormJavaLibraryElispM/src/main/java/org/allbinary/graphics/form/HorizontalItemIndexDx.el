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
;;;; package org.allbinary.graphics.form

(defclass HorizontalItemIndexDx (ItemIndexDx)
  ((f_scrollCurrentSelectionForm :initform nil)))

    
(defun HorizontalItemIndexDx.jnew_1 (l_scrollCurrentSelectionForm)
  (let ((this (make-instance 'HorizontalItemIndexDx)))
    (HorizontalItemIndexDx.jinit_1 this l_scrollCurrentSelectionForm)
    this))

(defun HorizontalItemIndexDx.jinit_1 (this l_scrollCurrentSelectionForm)
  (JR.superInit "ItemIndexDx" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scrollCurrentSelectionForm) l_scrollCurrentSelectionForm)))
  this)

    
(unless (fboundp 'jm_getDx_4) (cl-defgeneric jm_getDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getDx_4 ((this HorizontalItemIndexDx) l_index l_item l_dx l_dy)
  (if (or (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getXHorizontalForm_4 (JR.lexicalField this 'f_scrollCurrentSelectionForm) l_index l_item l_dx l_dy))))))
(JR.inheritStatics "HorizontalItemIndexDx" "ItemIndexDx")


(JR.classPackage "HorizontalItemIndexDx" "org.allbinary.graphics.form")

