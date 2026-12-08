;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.android

(defclass ViewSwapper (JObject)
  ((f_rootViewId :initform 0)
   (f_activity :initform nil)
   (f_currentMainViewId :initform 0)
   (f_mainViewArray :initform nil)
   (f_topViewArray :initform nil)))

(defvar ViewSwapper.jcell_NULL_VIEW_ARRAY :jnone)
(defun ViewSwapper.jstatic_NULL_VIEW_ARRAY ()
  (when (eq ViewSwapper.jcell_NULL_VIEW_ARRAY :jnone) (setq ViewSwapper.jcell_NULL_VIEW_ARRAY nil) (setq ViewSwapper.jcell_NULL_VIEW_ARRAY (JR.newArray nil 0)))
  ViewSwapper.jcell_NULL_VIEW_ARRAY)
(defun ViewSwapper.jset_NULL_VIEW_ARRAY (value) (setq ViewSwapper.jcell_NULL_VIEW_ARRAY value))
(gv-define-simple-setter ViewSwapper.jstatic_NULL_VIEW_ARRAY ViewSwapper.jset_NULL_VIEW_ARRAY)

    
(defun ViewSwapper.jnew_2 (l_activity l_rootViewId)
  (let ((this (make-instance 'ViewSwapper)))
    (ViewSwapper.jinit_2 this l_activity l_rootViewId)
    this))

(defun ViewSwapper.jinit_2 (this l_activity l_rootViewId)
    
    
    (setf (slot-value this 'f_currentMainViewId) (JR.i32 (- 1)))
    (setf (slot-value this 'f_mainViewArray) (ViewSwapper.jstatic_NULL_VIEW_ARRAY))
    (setf (slot-value this 'f_topViewArray) (ViewSwapper.jstatic_NULL_VIEW_ARRAY))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_activity) l_activity)
        (setf (JR.lexicalField this 'f_rootViewId) l_rootViewId)))
  this)

    
(unless (fboundp 'jm_setMainViews_1) (cl-defgeneric jm_setMainViews_1 (this p1)))
(cl-defmethod jm_setMainViews_1 ((this ViewSwapper) l_viewArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mainViewArray) l_viewArray))))

    
(unless (fboundp 'jm_setTopViewArray_1) (cl-defgeneric jm_setTopViewArray_1 (this p1)))
(cl-defmethod jm_setTopViewArray_1 ((this ViewSwapper) l_topViewArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_topViewArray) l_topViewArray))))

    
(unless (fboundp 'jm_setMainView_1) (cl-defgeneric jm_setMainView_1 (this p1)))
(cl-defmethod jm_setMainView_1 ((this ViewSwapper) l_id)
  (let (l_viewGroup l_index)
    (cl-block jreturn
        (setf l_viewGroup (jm_findViewById_1 (JR.lexicalField this 'f_activity) (JR.lexicalField this 'f_rootViewId)))
        (if (/= l_id (JR.lexicalField this 'f_currentMainViewId))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_topViewArray)))
                    (cl-block jcontinue
                (jm_removeView_1 l_viewGroup (aref (JR.lexicalField this 'f_topViewArray) l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_mainViewArray)))
                    (cl-block jcontinue
                (if (/= l_id (jm_getId_0 (aref (JR.lexicalField this 'f_mainViewArray) l_index)))
                    (progn
                    (jm_removeView_1 l_viewGroup (aref (JR.lexicalField this 'f_mainViewArray) l_index)))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_mainViewArray)))
                    (cl-block jcontinue
                (if (= l_id (jm_getId_0 (aref (JR.lexicalField this 'f_mainViewArray) l_index)))
                    (progn
                    (jm_addView_1 l_viewGroup (aref (JR.lexicalField this 'f_mainViewArray) l_index))
                    (setf (JR.lexicalField this 'f_currentMainViewId) l_id))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_topViewArray)))
                    (cl-block jcontinue
                (jm_addView_1 l_viewGroup (aref (JR.lexicalField this 'f_topViewArray) l_index)))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))


(JR.classPackage "ViewSwapper" "org.allbinary.android")

