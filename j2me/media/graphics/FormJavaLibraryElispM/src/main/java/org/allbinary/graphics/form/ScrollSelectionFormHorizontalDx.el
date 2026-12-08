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

(defclass ScrollSelectionFormHorizontalDx (ItemIndexDx)
  ((f_scrollSelectionForm :initform nil)))

    
(defun ScrollSelectionFormHorizontalDx.jnew_1 (l_scrollSelectionForm)
  (let ((this (make-instance 'ScrollSelectionFormHorizontalDx)))
    (ScrollSelectionFormHorizontalDx.jinit_1 this l_scrollSelectionForm)
    this))

(defun ScrollSelectionFormHorizontalDx.jinit_1 (this l_scrollSelectionForm)
  (JR.superInit "ItemIndexDx" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scrollSelectionForm) l_scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_getDx_4) (cl-defgeneric jm_getDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getDx_4 ((this ScrollSelectionFormHorizontalDx) l_index l_item l_dx l_dy)
  (if (or (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSelectedIndexForPointHorizontalDx_4 (JR.lexicalField this 'f_scrollSelectionForm) l_index l_item l_dx l_dy))))))
(JR.inheritStatics "ScrollSelectionFormHorizontalDx" "ItemIndexDx")


(JR.classPackage "ScrollSelectionFormHorizontalDx" "org.allbinary.graphics.form")

