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

(defclass MultipleScrollSelectionFormHorizontalPaintable (ItemIndexPaintable)
  ((f_multipleScrollSelectionForm :initform nil)))

    
(defun MultipleScrollSelectionFormHorizontalPaintable.jnew_1 (l_multipleScrollSelectionForm)
  (let ((this (make-instance 'MultipleScrollSelectionFormHorizontalPaintable)))
    (MultipleScrollSelectionFormHorizontalPaintable.jinit_1 this l_multipleScrollSelectionForm)
    this))

(defun MultipleScrollSelectionFormHorizontalPaintable.jinit_1 (this l_multipleScrollSelectionForm)
  (JR.superInit "ItemIndexPaintable" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_multipleScrollSelectionForm) l_multipleScrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this MultipleScrollSelectionFormHorizontalPaintable) l_graphics l_index l_item l_dx l_dy)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_paintHorizontal_5 (JR.lexicalField this 'f_multipleScrollSelectionForm) l_graphics l_index l_item l_dx l_dy))))))
(JR.inheritStatics "MultipleScrollSelectionFormHorizontalPaintable" "ItemIndexPaintable")


(JR.classPackage "MultipleScrollSelectionFormHorizontalPaintable" "org.allbinary.graphics.form")

