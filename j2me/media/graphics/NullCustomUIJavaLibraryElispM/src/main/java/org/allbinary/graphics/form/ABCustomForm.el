;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(defclass ABCustomForm (AllBinaryCustomScreen)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun ABCustomForm.jnew_4 (l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABCustomForm)))
    (ABCustomForm.jinit_4 this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABCustomForm.jinit_4 (this l_title l_items l_backgroundBasicColor l_foregroundBasicColor)
  (JR.superInit "AllBinaryCustomScreen" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getAllitems_0) (cl-defgeneric jm_getAllitems_0 (this)))
(cl-defmethod jm_getAllitems_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setSelectedIndex_1) (cl-defgeneric jm_setSelectedIndex_1 (this p1)))
(cl-defmethod jm_setSelectedIndex_1 ((this ABCustomForm) l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedIndex_0) (cl-defgeneric jm_getSelectedIndex_0 (this)))
(cl-defmethod jm_getSelectedIndex_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_deleteAll_0) (cl-defgeneric jm_deleteAll_0 (this)))
(cl-defmethod jm_deleteAll_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this ABCustomForm) l_itemNum)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this ABCustomForm) l_item)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this ABCustomForm) l_itemNum l_item)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this ABCustomForm) l_itemNum l_item)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this ABCustomForm) l_itemNum)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ABCustomItem.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ABCustomForm) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this ABCustomForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "ABCustomForm" "AllBinaryCustomScreen")


(JR.classPackage "ABCustomForm" "org.allbinary.graphics.form")

