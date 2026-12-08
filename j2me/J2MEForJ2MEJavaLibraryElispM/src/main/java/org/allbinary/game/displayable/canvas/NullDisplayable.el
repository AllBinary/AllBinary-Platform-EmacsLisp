;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.displayable.canvas

;J2MEForJ2ME
(defclass NullDisplayable (Canvas)
  ((f_baseGameStatistics :initform nil)))

(defvar NullDisplayable.jcell_SINGLETON :jnone)
(defun NullDisplayable.jstatic_SINGLETON ()
  (when (eq NullDisplayable.jcell_SINGLETON :jnone) (setq NullDisplayable.jcell_SINGLETON nil) (setq NullDisplayable.jcell_SINGLETON (NullDisplayable.jnew_0)))
  NullDisplayable.jcell_SINGLETON)
(defun NullDisplayable.jset_SINGLETON (value) (setq NullDisplayable.jcell_SINGLETON value))
(gv-define-simple-setter NullDisplayable.jstatic_SINGLETON NullDisplayable.jset_SINGLETON)

    
(defun NullDisplayable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullDisplayable.jstatic_SINGLETON)))))

    
(defun NullDisplayable.jnew_0 ()
  (let ((this (make-instance 'NullDisplayable)))
    (NullDisplayable.jinit_0 this)
    this))

(defun NullDisplayable.jinit_0 (this)
  (JR.superInit "Canvas" 0 this)
    (setf (slot-value this 'f_baseGameStatistics) (GameStatisticsFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NullDisplayable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_nextRefresh_0 (JR.lexicalField this 'f_baseGameStatistics))))))
(JR.inheritStatics "NullDisplayable" "Canvas")


(JR.classPackage "NullDisplayable" "org.allbinary.game.displayable.canvas")

