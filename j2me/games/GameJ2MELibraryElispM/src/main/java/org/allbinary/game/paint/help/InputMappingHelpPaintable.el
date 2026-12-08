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
;;;; package org.allbinary.game.paint.help

(defclass InputMappingHelpPaintable (HelpPaintable)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_stringUtil :initform nil)
   (f_basicColorFactory :initform nil)
   (f_NONE :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_gameInputMappingArray :initform nil)
   (f_keyMappingArray :initform nil)
   (f_actionBasicColor :initform nil)
   (f_inputBasicColorArray :initform nil)
   (f_selectedBasicColor :initform nil)
   (f_updateMyFontProperties :initform nil)))

(defvar InputMappingHelpPaintable.jcell_AND :jnone)
(defun InputMappingHelpPaintable.jstatic_AND ()
  (when (eq InputMappingHelpPaintable.jcell_AND :jnone) (setq InputMappingHelpPaintable.jcell_AND nil) (setq InputMappingHelpPaintable.jcell_AND " and "))
  InputMappingHelpPaintable.jcell_AND)
(defun InputMappingHelpPaintable.jset_AND (value) (setq InputMappingHelpPaintable.jcell_AND value))
(gv-define-simple-setter InputMappingHelpPaintable.jstatic_AND InputMappingHelpPaintable.jset_AND)

(defvar InputMappingHelpPaintable.jcell_SEP :jnone)
(defun InputMappingHelpPaintable.jstatic_SEP ()
  (when (eq InputMappingHelpPaintable.jcell_SEP :jnone) (setq InputMappingHelpPaintable.jcell_SEP nil) (setq InputMappingHelpPaintable.jcell_SEP ", "))
  InputMappingHelpPaintable.jcell_SEP)
(defun InputMappingHelpPaintable.jset_SEP (value) (setq InputMappingHelpPaintable.jcell_SEP value))
(gv-define-simple-setter InputMappingHelpPaintable.jstatic_SEP InputMappingHelpPaintable.jset_SEP)

(defvar InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND :jnone)
(defun InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND ()
  (when (eq InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND :jnone) (setq InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND nil) (setq InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND ", and "))
  InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND)
(defun InputMappingHelpPaintable.jset_MORE_THAN_TWO_IN_LIST_AND (value) (setq InputMappingHelpPaintable.jcell_MORE_THAN_TWO_IN_LIST_AND value))
(gv-define-simple-setter InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND InputMappingHelpPaintable.jset_MORE_THAN_TWO_IN_LIST_AND)

    
(defun InputMappingHelpPaintable.jnew_3 (l_gameInputMappingArray l_backgroundBasicColor l_basicColor)
  (let ((this (make-instance 'InputMappingHelpPaintable)))
    (InputMappingHelpPaintable.jinit_3 this l_gameInputMappingArray l_backgroundBasicColor l_basicColor)
    this))

(defun InputMappingHelpPaintable.jinit_3 (this l_gameInputMappingArray l_backgroundBasicColor l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HelpPaintable" 3 this "Input Mapping" l_backgroundBasicColor l_basicColor)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_keyMappingArray) (JR.newArray nil 0))
    (setf (slot-value this 'f_actionBasicColor) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY))
    (setf (slot-value this 'f_inputBasicColorArray) (JR.newArray nil 0 0))
    
    (setf (slot-value this 'f_updateMyFontProperties) (UpdateMyFontProperties.jnew_0)) nil)
        (setf (JR.lexicalField this 'f_gameInputMappingArray) l_gameInputMappingArray)
        (jm_update_2 this (JR.lexicalField this 'f_NONE) (JR.lexicalField this 'f_NONE))
        (if (or (eq l_backgroundBasicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_WHITE)) (eq l_basicColor (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_WHITE)))
            (progn
            (setf (JR.lexicalField this 'f_selectedBasicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED)))
            (progn
            (setf (JR.lexicalField this 'f_selectedBasicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_WHITE))))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this InputMappingHelpPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font l_updateMyFontProperties l_stringMaker l_inputInfo l_size l_list l_keyMappings l_actionString l_input l_size2 l_index2 l_index)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf l_updateMyFontProperties (UpdateMyFontProperties.jnew_0))
        (setf (slot-value l_updateMyFontProperties 'f_charHeight) (jm_getHeight_0 l_font))
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_inputInfo (JR.lexicalField this 'f_inputInfo))
        (setf l_size (length l_inputInfo))
        (setf (slot-value l_updateMyFontProperties 'f_actionStringArray) (JR.newArray nil l_size))
        (setf (slot-value l_updateMyFontProperties 'f_keymappingBeginWidthArray) (JR.tagArray "I" (JR.newArray 0 l_size)))
        (setf (slot-value l_updateMyFontProperties 'f_actionStringDeltaXArray) (JR.tagArray "I" (JR.newArray 0 l_size)))
        (setf (slot-value l_updateMyFontProperties 'f_inputDeltaXArray) (JR.newArray 0 l_size 0))
        (setf (slot-value l_updateMyFontProperties 'f_sepArray) (JR.newArray nil l_size 0))
        (setf (slot-value l_updateMyFontProperties 'f_sepWidthArray) (JR.newArray 0 l_size 0))
        (setf l_list nil)
        (setf l_keyMappings nil)
        (setf l_actionString nil)
        (setf l_input nil)
        (setf l_size2 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_list (aref (JR.lexicalField this 'f_keyMappingArray) l_index))
            (setf l_keyMappings (jm_get_1 this l_list))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (setf l_actionString (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (aref l_inputInfo l_index)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_COLON)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))))
            (setf (aref (slot-value l_updateMyFontProperties 'f_actionStringArray) l_index) l_actionString)
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (setf (aref (slot-value l_updateMyFontProperties 'f_keymappingBeginWidthArray) l_index) (ash (jm_stringWidth_1 l_font (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker (aref (slot-value l_updateMyFontProperties 'f_actionStringArray) l_index)) l_keyMappings))) (- (logand 1 31))))
            (setf (aref (slot-value l_updateMyFontProperties 'f_actionStringDeltaXArray) l_index) (jm_stringWidth_1 l_font l_actionString))
            (setf l_size2 (jm_size_0 l_list))
            (setf (aref (slot-value l_updateMyFontProperties 'f_inputDeltaXArray) l_index) (JR.tagArray "I" (JR.newArray 0 l_size2)))
            (setf (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) (JR.newArray nil l_size2))
            (setf (aref (slot-value l_updateMyFontProperties 'f_sepWidthArray) l_index) (JR.tagArray "I" (JR.newArray 0 l_size2)))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf l_input (aref (slot-value l_list 'f_objectArray) l_index2))
                (setf (aref (aref (slot-value l_updateMyFontProperties 'f_inputDeltaXArray) l_index) l_index2) (jm_stringWidth_1 l_font (jm_getName_0 l_input)))
                (setf (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2) (JR.lexicalField this 'f_EMPTY_STRING))
                (if (< (JR.i32 (+ l_index2 1)) (jm_size_0 l_list))
                    (progn
                    (if (= (jm_size_0 l_list) 2)
                        (progn
                        (setf (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2) (InputMappingHelpPaintable.jstatic_AND)))
                        (progn
                        (if (= (JR.i32 (+ l_index2 2)) (jm_size_0 l_list))
                            (progn
                            (setf (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2) (InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND)))
                            (progn
                            (setf (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2) (InputMappingHelpPaintable.jstatic_SEP))))))))
                (if (not (eq (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2) (JR.lexicalField this 'f_EMPTY_STRING)))
                    (progn
                    (setf (aref (aref (slot-value l_updateMyFontProperties 'f_sepWidthArray) l_index) l_index2) (jm_stringWidth_1 l_font (aref (aref (slot-value l_updateMyFontProperties 'f_sepArray) l_index) l_index2))))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_updateMyFontProperties) l_updateMyFontProperties)
        (JR.superCall (quote HelpPaintable) (function jm_updateMeasurement_1) this l_graphics)))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this InputMappingHelpPaintable) l_selectedGameKey l_selectedInput)
  (let (l_stringMaker l_gameKeyMapping l_size l_keyInfo l_keyMappingArray l_actionBasicColor l_inputBasicColorArray l_gameInputMapping l_gameKey l_list l_size2 l_index2 l_indexOfSelectedInput l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) "selected GameKey: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_selectedGameKey)) " Input: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_selectedInput))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (setf l_gameKeyMapping (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))
        (setf l_size (length (JR.lexicalField this 'f_gameInputMappingArray)))
        (setf l_keyInfo (JR.newArray nil l_size))
        (setf l_keyMappingArray (JR.newArray nil l_size))
        (setf l_actionBasicColor (JR.newArray nil l_size))
        (setf l_inputBasicColorArray (JR.newArray nil l_size))
        (setf l_gameInputMapping nil)
        (setf l_gameKey nil)
        (setf l_list nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_gameInputMapping (aref (JR.lexicalField this 'f_gameInputMappingArray) l_index))
            (setf l_gameKey (jm_getGameKey_0 l_gameInputMapping))
            (setf l_list (jm_getMappedInput_1 (jm_getInputMapping_0 l_gameKeyMapping) l_gameKey))
            (setf l_size2 (jm_size_0 l_list))
            (setf (aref l_inputBasicColorArray l_index) (JR.newArray nil l_size2))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf (aref (aref l_inputBasicColorArray l_index) l_index2) (JR.lexicalField this 'f_basicColor)))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (if (eq l_gameKey l_selectedGameKey)
                (progn
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker "Found: selected GameKey: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_selectedGameKey))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                (setf (aref l_actionBasicColor l_index) (JR.lexicalField this 'f_selectedBasicColor))
                (setf l_indexOfSelectedInput (jm_indexOf_1 l_list l_selectedInput))
                (if (>= l_indexOfSelectedInput 0)
                    (progn
                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker "Found: selected Input: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_selectedInput))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
                    (setf (aref (aref l_inputBasicColorArray l_index) l_indexOfSelectedInput) (JR.lexicalField this 'f_selectedBasicColor)))))
                (progn
                (setf (aref l_actionBasicColor l_index) (JR.lexicalField this 'f_basicColor))))
            (setf (aref l_keyInfo l_index) (jm_getName_0 l_gameInputMapping))
            (setf (aref l_keyMappingArray l_index) l_list))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_keyMappingArray) l_keyMappingArray)
        (setf (JR.lexicalField this 'f_actionBasicColor) l_actionBasicColor)
        (setf (JR.lexicalField this 'f_inputBasicColorArray) l_inputBasicColorArray)
        (JR.superCall (quote HelpPaintable) (function jm_setInputInfoP_1) this l_keyInfo)
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this InputMappingHelpPaintable) l_keyList)
  (let (l_stringBuffer l_key l_size l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_key nil)
        (setf l_size (jm_size_0 l_keyList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (aref (slot-value l_keyList 'f_objectArray) l_index))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_key))
            (if (< (JR.i32 (+ l_index 1)) (jm_size_0 l_keyList))
                (progn
                (if (= (jm_size_0 l_keyList) 2)
                    (progn
                    (jm_append_1 l_stringBuffer (InputMappingHelpPaintable.jstatic_AND)))
                    (progn
                    (if (= (JR.i32 (+ l_index 2)) (jm_size_0 l_keyList))
                        (progn
                        (jm_append_1 l_stringBuffer (InputMappingHelpPaintable.jstatic_MORE_THAN_TWO_IN_LIST_AND)))
                        (progn
                        (jm_append_1 l_stringBuffer (InputMappingHelpPaintable.jstatic_SEP)))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this InputMappingHelpPaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_halfWidth l_inputInfo l_size l_y l_deltaX l_size2 l_actionString l_input l_list l_sep l_beginWidth l_index2 l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (setf l_halfWidth (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfo)))
        (jm_setColor_1 l_graphics (jm_intValue_0 (JR.lexicalField this 'f_basicColor)))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_title) (JR.i32 (- l_halfWidth (JR.lexicalField this 'f_titleBeginWidth))) (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_charHeight) (JR.lexicalField this 'f_anchor))
        (setf l_inputInfo (JR.lexicalField this 'f_inputInfo))
        (setf l_size (length l_inputInfo))
        (setf l_y 0)
        (setf l_deltaX 0)
        (setf l_size2 0)
        (setf l_actionString nil)
        (setf l_input nil)
        (setf l_list nil)
        (setf l_sep nil)
        (setf l_beginWidth 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_y (JR.i32 (* (JR.i32 (+ l_index 3)) (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_charHeight))))
            (setf l_deltaX 0)
            (setf l_list (aref (JR.lexicalField this 'f_keyMappingArray) l_index))
            (setf l_size2 (jm_size_0 l_list))
            (setf l_beginWidth (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_keymappingBeginWidthArray) l_index))
            (jm_setColor_1 l_graphics (jm_intValue_0 (aref (JR.lexicalField this 'f_actionBasicColor) l_index)))
            (setf l_actionString (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_actionStringArray) l_index))
            (jm_drawString_4 l_graphics l_actionString (JR.i32 (+ (JR.i32 (- l_halfWidth l_beginWidth)) l_deltaX)) l_y (JR.lexicalField this 'f_anchor))
            (setf l_deltaX (JR.i32 (+ l_deltaX (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_actionStringDeltaXArray) l_index))))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf l_input (aref (slot-value l_list 'f_objectArray) l_index2))
                (jm_setColor_1 l_graphics (jm_intValue_0 (aref (aref (JR.lexicalField this 'f_inputBasicColorArray) l_index) l_index2)))
                (jm_drawString_4 l_graphics (jm_getName_0 l_input) (JR.i32 (+ (JR.i32 (- l_halfWidth l_beginWidth)) l_deltaX)) l_y (JR.lexicalField this 'f_anchor))
                (setf l_deltaX (JR.i32 (+ l_deltaX (aref (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_inputDeltaXArray) l_index) l_index2))))
                (setf l_sep (aref (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_sepArray) l_index) l_index2))
                (jm_setColor_1 l_graphics (jm_intValue_0 (JR.lexicalField this 'f_basicColor)))
                (jm_drawString_4 l_graphics l_sep (JR.i32 (+ (JR.i32 (- l_halfWidth l_beginWidth)) l_deltaX)) l_y (JR.lexicalField this 'f_anchor))
                (setf l_deltaX (JR.i32 (+ l_deltaX (aref (aref (slot-value (JR.lexicalField this 'f_updateMyFontProperties) 'f_sepWidthArray) l_index) l_index2)))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "InputMappingHelpPaintable" "HelpPaintable")


(JR.classPackage "InputMappingHelpPaintable" "org.allbinary.game.paint.help")

