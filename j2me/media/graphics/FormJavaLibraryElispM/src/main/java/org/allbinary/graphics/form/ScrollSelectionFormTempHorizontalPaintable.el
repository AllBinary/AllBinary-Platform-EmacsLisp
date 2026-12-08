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

(defclass ScrollSelectionFormTempHorizontalPaintable (ItemIndexPaintable)
  ((f_scrollSelectionForm :initform nil)))

    
(defun ScrollSelectionFormTempHorizontalPaintable.jnew_1 (l_scrollSelectionForm)
  (let ((this (make-instance 'ScrollSelectionFormTempHorizontalPaintable)))
    (ScrollSelectionFormTempHorizontalPaintable.jinit_1 this l_scrollSelectionForm)
    this))

(defun ScrollSelectionFormTempHorizontalPaintable.jinit_1 (this l_scrollSelectionForm)
  (JR.superInit "ItemIndexPaintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scrollSelectionForm) l_scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this ScrollSelectionFormTempHorizontalPaintable) l_graphics l_index l_item l_dx l_dy)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_paintItemTempHorizontal_5 (JR.lexicalField this 'f_scrollSelectionForm) l_graphics l_index l_item l_dx l_dy))))))
(JR.inheritStatics "ScrollSelectionFormTempHorizontalPaintable" "ItemIndexPaintable")


(JR.classPackage "ScrollSelectionFormTempHorizontalPaintable" "org.allbinary.graphics.form")

