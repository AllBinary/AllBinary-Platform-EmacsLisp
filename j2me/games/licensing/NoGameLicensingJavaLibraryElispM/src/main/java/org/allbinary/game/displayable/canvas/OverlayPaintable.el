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
;;;; package org.allbinary.game.displayable.canvas

(defclass OverlayPaintable (InitUpdatePaintable)
  ((f_logUtil :initform nil)))

    
(defun OverlayPaintable.jnew_0 ()
  (let ((this (make-instance 'OverlayPaintable)))
    (OverlayPaintable.jinit_0 this)
    this))

(defun OverlayPaintable.jinit_0 (this)
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this OverlayPaintable))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            nil) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this OverlayPaintable) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "OverlayPaintable" "InitUpdatePaintable")


(JR.classPackage "OverlayPaintable" "org.allbinary.game.displayable.canvas")

