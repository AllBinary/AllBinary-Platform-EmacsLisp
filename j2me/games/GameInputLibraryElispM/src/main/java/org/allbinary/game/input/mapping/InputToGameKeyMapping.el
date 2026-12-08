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
;;;; package org.allbinary.game.input.mapping

(defclass InputToGameKeyMapping (InputMapping)
  ((f_gameKeyFactory :initform nil)
   (f_mappedGameKeys :initform nil)
   (f_platformToGameKeyMapping :initform nil)
   (f_negativePlatformToGameKeyMapping :initform nil)))

(defvar InputToGameKeyMapping.jcell_instance :jnone)
(defun InputToGameKeyMapping.jstatic_instance ()
  (when (eq InputToGameKeyMapping.jcell_instance :jnone) (setq InputToGameKeyMapping.jcell_instance nil) (setq InputToGameKeyMapping.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  InputToGameKeyMapping.jcell_instance)
(defun InputToGameKeyMapping.jset_instance (value) (setq InputToGameKeyMapping.jcell_instance value))
(gv-define-simple-setter InputToGameKeyMapping.jstatic_instance InputToGameKeyMapping.jset_instance)

    
(defun InputToGameKeyMapping.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (InputToGameKeyMapping.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (InputToGameKeyMapping.jstatic_instance) (InputToGameKeyMapping.jnew_0))))
        (cl-return-from jreturn (InputToGameKeyMapping.jstatic_instance)))))

    
(defun InputToGameKeyMapping.jnew_0 ()
  (let ((this (make-instance 'InputToGameKeyMapping)))
    (InputToGameKeyMapping.jinit_0 this)
    this))

(defun InputToGameKeyMapping.jinit_0 (this)
  (JR.superInit "InputMapping" 0 this)
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0))
    (setf (slot-value this 'f_mappedGameKeys) (vector (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_UP) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_DOWN) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEFT) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_RIGHT)))
    (setf (slot-value this 'f_platformToGameKeyMapping) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_negativePlatformToGameKeyMapping) (JR.newArray nil 0))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_clear_0 this)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this InputToGameKeyMapping))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_platformToGameKeyMapping)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_index) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeAll_0) (cl-defgeneric jm_removeAll_0 (this)))
(cl-defmethod jm_removeAll_0 ((this InputToGameKeyMapping))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote InputMapping) (function jm_removeAll_0) this)
        (jm_clear_0 this))))

    
(unless (fboundp 'jm_addMapping_1) (cl-defgeneric jm_addMapping_1 (this p1)))
(cl-defmethod jm_addMapping_1 ((this InputToGameKeyMapping) l_inputToGameKeyMapping)
  (if (or (and l_inputToGameKeyMapping (with-no-warnings (cl-next-method-p)) (cl-find-class 'InputToGameKeyMapping) (not (JR.instanceOf l_inputToGameKeyMapping 'InputToGameKeyMapping)))) (cl-call-next-method)
  (let (l_input l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_getMaxMappable_0 l_inputToGameKeyMapping) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_input (jm_getInstance_1 l_inputToGameKeyMapping l_index))
            (if (not (eq l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE)))
                (progn
                (jm_addAll_2 this l_input (jm_getMappedInput_1 l_inputToGameKeyMapping l_input)))))
                (setf l_index (JR.i32 (- l_index 1))))))))))

    
(unless (fboundp 'jm_addAll_2) (cl-defgeneric jm_addAll_2 (this p1 p2)))
(cl-defmethod jm_addAll_2 ((this InputToGameKeyMapping) l_input l_list)
  (let (l_mappedToInput l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_mappedToInput (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_add_2 this l_input l_mappedToInput))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this InputToGameKeyMapping) l_input l_mappedToInput)
  (if (or (and l_input (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_input 'Input))) (and l_mappedToInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_mappedToInput 'Input)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote InputMapping) (function jm_add_2) this l_input l_mappedToInput)
        (jm_set_2 this l_input l_mappedToInput)))))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this InputToGameKeyMapping) l_input l_mappedToInput)
  (if (or (and l_input (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_input 'Input))) (and l_mappedToInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'Input) (not (JR.instanceOf l_mappedToInput 'Input)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_input)) " == ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_mappedToInput))) this "InputToGameKeyMapping::remove")
        (JR.superCall (quote InputMapping) (function jm_remove_2) this l_input l_mappedToInput)
        (jm_set_2 this l_input (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE))))))

    
(unless (fboundp 'jm_set_2) (cl-defgeneric jm_set_2 (this p1 p2)))
(cl-defmethod jm_set_2 ((this InputToGameKeyMapping) l_input l_mappedToInput)
  (let (l_id)
    (cl-block jreturn
        (setf l_id (jm_getId_0 l_mappedToInput))
        (if (and (>= l_id 0) (< l_id (length (JR.lexicalField this 'f_platformToGameKeyMapping))))
            (progn
            (setf (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_id) l_input))))))

    
(unless (fboundp 'jm_getMaxMappable_0) (cl-defgeneric jm_getMaxMappable_0 (this)))
(cl-defmethod jm_getMaxMappable_0 ((this InputToGameKeyMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (length (JR.lexicalField this 'f_platformToGameKeyMapping))))))

    
(unless (fboundp 'jm_getReverseInstance_1) (cl-defgeneric jm_getReverseInstance_1 (this p1)))
(cl-defmethod jm_getReverseInstance_1 ((this InputToGameKeyMapping) l_id)
  (let (l_list l_inputFactory l_input l_index)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_platformToGameKeyMapping)))
                (cl-block jcontinue
            (if (= (jm_getId_0 (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_index)) l_id)
                (progn
                (setf l_input (jm_getInstanceById_1 l_inputFactory l_index))
                (if (not (null l_input))
                    (progn
                    (jm_add_1 l_list l_input))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_initGameKey_2) (cl-defgeneric jm_initGameKey_2 (this p1 p2)))
(cl-defmethod jm_initGameKey_2 ((this InputToGameKeyMapping) l_canvas l_gameKey)
  (let (l_key)
    (cl-block jreturn
        (setf l_key (jm_getKeyCode_1 l_canvas (jm_getId_0 l_gameKey)))
        (if (and (< l_key 0) (< (JR.i32 (- l_key)) (length (JR.lexicalField this 'f_negativePlatformToGameKeyMapping))))
            (progn
            (setf (aref (JR.lexicalField this 'f_negativePlatformToGameKeyMapping) (JR.i32 (- l_key))) l_gameKey))
            (if (> l_key 0)
            (progn
            (if (eq (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_key) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE))
                (progn
                (setf (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_key) l_gameKey))))
            (progn
            (PreLogUtil.jm_putOE_4 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_toString_0 l_gameKey)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)) l_key)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) (JR.newException "Exception"))))))))

    
(unless (fboundp 'jm_getSmallestCanvasGameKeyCode_1) (cl-defgeneric jm_getSmallestCanvasGameKeyCode_1 (this p1)))
(cl-defmethod jm_getSmallestCanvasGameKeyCode_1 ((this InputToGameKeyMapping) l_canvas)
  (let (l_nextKey l_smallestKey l_index)
    (cl-block jreturn
        (setf l_nextKey 0)
        (setf l_smallestKey 0)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_mappedGameKeys)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_nextKey (jm_getKeyCode_1 l_canvas (jm_getId_0 (aref (JR.lexicalField this 'f_mappedGameKeys) l_index))))
            (if (< l_nextKey l_smallestKey)
                (progn
                (setf l_smallestKey l_nextKey)))))))
        (cl-return-from jreturn l_smallestKey))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this InputToGameKeyMapping) l_canvas)
  (let (l_negativePlatformToGameKeyMapping l_smallestKey l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_negativePlatformToGameKeyMapping (JR.newArray nil 0))
            (setf l_smallestKey (jm_getSmallestCanvasGameKeyCode_1 this l_canvas))
            (if (< l_smallestKey 0)
                (progn
                (setf l_smallestKey (JR.i32 (- l_smallestKey 1)))
                (if (< l_smallestKey (JR.i32 (- 256)))
                    (progn
                    (setf l_smallestKey (JR.i32 (- 256)))))
                (setf l_negativePlatformToGameKeyMapping (JR.newArray nil (JR.i32 (- l_smallestKey))))
                (progn
                    (setf l_index (length l_negativePlatformToGameKeyMapping))
                    (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                        (cl-block jcontinue
                    (setf (aref l_negativePlatformToGameKeyMapping l_index) (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE))))))
                (setf (JR.lexicalField this 'f_negativePlatformToGameKeyMapping) l_negativePlatformToGameKeyMapping)))
            (progn
                (setf l_index (length (JR.lexicalField this 'f_mappedGameKeys)))
                (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                    (cl-block jcontinue
                (jm_initGameKey_2 this l_canvas (aref (JR.lexicalField this 'f_mappedGameKeys) l_index))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Throwable ))) (let ((l_t (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_t))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getInstanceForCanvas_2) (cl-defgeneric jm_getInstanceForCanvas_2 (this p1 p2)))
(cl-defmethod jm_getInstanceForCanvas_2 ((this InputToGameKeyMapping) l_canvas l_id)
  (let ()
    (cl-block jreturn
        (if (and (>= l_id 0) (< l_id (length (JR.lexicalField this 'f_platformToGameKeyMapping))))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_id)))
            (if (and (< l_id 0) (< (JR.i32 (- l_id)) (length (JR.lexicalField this 'f_negativePlatformToGameKeyMapping))))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_negativePlatformToGameKeyMapping) (JR.i32 (- l_id)))))
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE))))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this InputToGameKeyMapping) l_id)
  (let ()
    (cl-block jreturn
        (if (and (>= l_id 0) (< l_id (length (JR.lexicalField this 'f_platformToGameKeyMapping))))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_platformToGameKeyMapping) l_id)))
            (if (and (< l_id 0) (< (JR.i32 (- l_id)) (length (JR.lexicalField this 'f_negativePlatformToGameKeyMapping))))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_negativePlatformToGameKeyMapping) (JR.i32 (- l_id)))))
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE))))))))
(JR.inheritStatics "InputToGameKeyMapping" "InputMapping")


(JR.classPackage "InputToGameKeyMapping" "org.allbinary.game.input.mapping")

